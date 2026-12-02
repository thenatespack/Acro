// swift-tools-version: 6.0
import PackageDescription
import Foundation

// Metal is always used on Apple platforms. The Vulkan backend (Vulkan + GLFW) is
// always built on Linux/Windows, and on macOS it is built when the Vulkan SDK is
// installed (it then runs on top of MoltenVK — handy for testing the Vulkan path).
// Set ENGINE_DISABLE_VULKAN=1 to skip it on macOS.
// ENGINE_WASM=1: building for WebAssembly (swift build --swift-sdk <wasm sdk>). The manifest is
// evaluated on the host, so it can't see the target triple; this switch turns off what the WASI
// sysroot lacks (Vulkan/GLFW, system zlib). Spike: see docs/wasm-spike.md.
let wasmBuild = ProcessInfo.processInfo.environment["ENGINE_WASM"] != nil

// ENGINE_HEADLESS=1: no Vulkan, GLFW or window system on any platform; the null graphics backend
// (Sources/EngineBackends/Backends/Null) is then the default. Dedicated server builds use it
// (docs/Server.md): the executable needs no libvulkan, libglfw or X11 on the machine that runs it.
let headlessBuild = ProcessInfo.processInfo.environment["ENGINE_HEADLESS"].map { $0 != "0" && !$0.isEmpty } ?? false

#if os(macOS)
let vulkanEnabled: Bool = {
    if wasmBuild || headlessBuild { return false }
    if ProcessInfo.processInfo.environment["ENGINE_DISABLE_VULKAN"] != nil { return false }
    let prefixes = ["/opt/homebrew", "/usr/local"]
    let sdk = ProcessInfo.processInfo.environment["VULKAN_SDK"].map { [$0] } ?? []
    return (prefixes + sdk).contains { FileManager.default.fileExists(atPath: "\($0)/include/vulkan/vulkan.h") }
}()
#else
let vulkanEnabled = !headlessBuild
#endif

// The engine is split into modules so release builds (whole-module optimization, which runs
// one module's optimizer on one core) can compile independent parts in parallel. `Engine` is
// the module everyone imports: it re-exports the rest (Sources/Engine/Exports.swift). Bottom
// up: EngineCore (math, input, logging, resources) → EngineScene (ECS, jobs, persistence) and
// EngineGraphics (the device API) → EngineBackends (Metal/Vulkan, windows), EngineText,
// EnginePhysics, EngineAudio → EngineAssets (database, importers, prefab component data),
// EngineNet, EngineUI → EngineRendering, and beside it EngineMeshBuild (the Mesh Builder's
// algorithms and the importers that run them) → Engine (the Engine class, packaging, game
// modules, editor tools).
var backendDependencies: [Target.Dependency] = []
var engineSwiftSettings: [SwiftSetting] = []
var vulkanTargets: [Target] = []

if vulkanEnabled {
    #if os(Windows)
    // No pkg-config on Windows. Separate module maps (under Windows/) link vulkan-1 and
    // glfw3; header and library locations come from VULKAN_SDK / GLFW_DIR (see below).
    vulkanTargets = [
        .systemLibrary(name: "CVulkan", path: "Windows/CVulkan"),
        .systemLibrary(name: "CGLFW", path: "Windows/CGLFW"),
    ]
    #else
    vulkanTargets = [
        .systemLibrary(
            name: "CVulkan",
            pkgConfig: "vulkan",
            providers: [.brew(["vulkan-loader", "vulkan-headers", "molten-vk"]), .apt(["libvulkan-dev"])]
        ),
        .systemLibrary(
            name: "CGLFW",
            pkgConfig: "glfw3",
            providers: [.brew(["glfw"]), .apt(["libglfw3-dev"])]
        ),
    ]
    #endif
    backendDependencies += ["CVulkan", "CGLFW"]
    engineSwiftSettings.append(.define("ENGINE_VULKAN"))
}

// Windows: point the compiler and linker at the Vulkan SDK ($VULKAN_SDK\Include, \Lib), GLFW
// ($GLFW_DIR\include, \lib) and zlib ($ZLIB_DIR\include, \lib). These use unsafeFlags, so on
// Windows this package can only be built as a root package, not consumed as a dependency.
// Without the env vars, set CPATH / LIB yourself or pass -Xcc -I... -Xlinker /LIBPATH:... on
// the command line.
var windowsLinkerSettings: [LinkerSetting] = []
#if os(Windows)
do {
    let env = ProcessInfo.processInfo.environment
    var cFlags: [String] = []
    var libFlags: [String] = []
    var dirs: [String] = env["ZLIB_DIR"].map { [$0] } ?? []
    if vulkanEnabled, let sdk = env["VULKAN_SDK"] {
        cFlags += ["-Xcc", "-I\(sdk)\\Include"]
        libFlags += ["-L\(sdk)\\Lib"]
    }
    if vulkanEnabled, let glfw = env["GLFW_DIR"] { dirs.append(glfw) }
    for dir in dirs {
        cFlags += ["-Xcc", "-I\(dir)\\include"]
        libFlags += ["-L\(dir)\\lib"]
    }
    if !cFlags.isEmpty { engineSwiftSettings.append(.unsafeFlags(cFlags)) }
    if !libFlags.isEmpty { windowsLinkerSettings = [.unsafeFlags(libFlags)] }
}
#endif

// zlib for the PNG writer (Image.swift). Ships with macOS and virtually every Linux distro;
// on Windows it comes from vcpkg or similar (see ZLIB_DIR above).
#if os(Windows)
let zlibTarget: Target = .systemLibrary(name: "CZlib", path: "Windows/CZlib")
#else
let zlibTarget: Target = .systemLibrary(
    name: "CZlib",
    pkgConfig: "zlib",
    providers: [.apt(["zlib1g-dev"]), .brew(["zlib"])]
)
#endif

// No zlib in the WASI sysroot: WebAssembly builds compile a vendored copy (Sources/CZlibWasm) as
// the same `CZlib` module.
let zlibModule: Target = wasmBuild
    ? .target(name: "CZlib", path: "Sources/CZlibWasm", exclude: ["LICENSE", "README.md"])
    : zlibTarget
let zlibDependency: [Target.Dependency] = ["CZlib"]
// astc-encoder uses std::mutex and std::condition_variable, which single-threaded WASI's libc++
// lacks. WebAssembly builds force-include no-op stand-ins (wasi/wasi_threads_shim.h) instead of
// changing the vendored sources.
let textureCodecDependency: [Target.Dependency] = ["CTextureCodec"]
let textureCodecWasmFlags: [CXXSetting] = wasmBuild
    ? [.headerSearchPath("wasi"), .unsafeFlags(["-include", "wasi_threads_shim.h"])]
    : []

// WebAssembly: `import Foundation` links all of Foundation, FoundationInternationalization and ICU
// (~35 MB of data) even when nothing from them is used, so the runtime modules import
// WASIFoundation there instead (FoundationEssentials plus the few Foundation-only APIs the engine
// uses). See docs/wasm-spike.md, "Size". One import remains: EngineCore's generated resource
// accessor (`Bundle.module`, unused on WASI and dead-stripped). So that it costs nothing:
// - Foundation isn't autolinked by the modules on top of EngineCore (its swiftmodule records
//   Foundation as a library to link). Code that really used Foundation would fail to link.
// - MemberImportVisibility keeps Foundation's extension members (`String(format:)`,
//   `.whitespaces`), loaded as EngineCore's dependency, out of files that import WASIFoundation.
let wasiFoundationTargets: [Target] = wasmBuild ? [.target(name: "WASIFoundation")] : []
let wasiFoundationDependency: [Target.Dependency] = wasmBuild ? ["WASIFoundation"] : []
// They're also compiled with WebAssembly SIMD (`-msimd128`, which Swift's code generation takes
// from the Clang options): `SIMD3<Float>` / `SIMD4<Float>` math (Vec3, Quat, Mat4: physics,
// animation, culling) becomes f32x4 instructions instead of one lane at a time. Every browser
// with WebGPU has SIMD128 (Chrome 91, Firefox 89, Safari 16.4), and its float operations round
// like the scalar ones, so results don't change. See docs/wasm-spike.md, "Performance".
let wasmFoundationSettings: [SwiftSetting] = wasmBuild
    ? [.enableUpcomingFeature("MemberImportVisibility"),
       .unsafeFlags(["Foundation", "FoundationInternationalization", "_FoundationICU", "CoreFoundation"]
        .flatMap { ["-Xfrontend", "-disable-autolink-library", "-Xfrontend", $0] } + ["-Xcc", "-msimd128"])]
    : []
engineSwiftSettings += wasmFoundationSettings

// The block-compression encoders (CTextureCodec) are optimized in debug builds too: unoptimized,
// astc-encoder's SIMD wrappers are many times slower (an uncached debug cook of SampleGame: 17 s
// instead of 2.8 s), and debug editors and tests encode. That needs unsafeFlags, which SwiftPM
// refuses in packages used as versioned dependencies, so they are only added when this package
// is not such a checkout. SwiftPM (.build/checkouts, or <--scratch-path>/checkouts) and Xcode
// (SourcePackages/checkouts) put dependencies in a folder named "checkouts". See README "Building".
let isDependencyCheckout = URL(fileURLWithPath: Context.packageDirectory).deletingLastPathComponent().lastPathComponent == "checkouts"
let textureCodecCFlags: [CSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-O2"], .when(configuration: .debug))]
let argon2CFlags: [CSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-O2"], .when(configuration: .debug))]
let textureCodecCXXFlags: [CXXSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-O2"], .when(configuration: .debug))]
    // Newer MSVC STLs (14.52+) refuse any clang older than 22 with error STL1000; the clang in
    // Swift's Windows toolchain lags behind, and the STL headers astc-encoder uses work with it.
    + [.define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows]))]

// Game modules (Sources/Engine/GameModule) resolve Engine's symbols against the host process
// when loaded, so hosts export them: executables do on macOS; on Linux they need
// --export-dynamic. unsafeFlags, so only in a checkout of this package (see above).
let exportsSymbols: [LinkerSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-Xlinker", "--export-dynamic"], .when(platforms: [.linux]))]

// Windows: a DLL can't leave symbols undefined, so a game module links against its host's
// import library and imports Engine from the running Editor.exe / GameRunner.exe by name. That
// needs Engine compiled with its public symbols exported (dllexport) and its importers using
// dllimport. SwiftPM compiles library targets with -static on Windows, which does neither,
// except targets in a .dynamic product. So on Windows Engine's product is .dynamic: Engine is
// compiled for export, the hosts (same package, so still linked statically) export its symbols
// and get Editor.lib / GameRunner.lib beside them, and game targets in other packages compile
// against it with dllimport. swift build also writes an Engine.dll that nothing loads.
#if os(Windows)
let engineProductType: Product.Library.LibraryType? = .dynamic
#else
let engineProductType: Product.Library.LibraryType? = nil
#endif

// Every engine module is in the Engine product, so on Windows (a .dynamic product) all of them
// are compiled with their public symbols exported.
let engineModules = ["EngineCore", "EngineScene", "EngineGraphics", "EngineBackends", "EngineText", "EnginePhysics", "EngineAudio",
                     "EngineAssets", "EngineMeshBuild", "EngineNet", "EngineUI", "EngineRendering", "Engine"]

// The builder tabs' modules (see the EditorBuilders target).
let editorBuilderModules = ["EditorBuildersMesh", "EditorBuildersWorld", "EditorBuilders2D", "EditorBuildersAnimation", "EditorBuildersLogic",
                            "EditorBuildersAudio"]

// WebAssembly: JavaScriptKit bridges Swift to the browser (WebGPU, canvas, input, Web Audio,
// fetch). Only a dependency of ENGINE_WASM=1 builds.
let webPackages: [Package.Dependency] = wasmBuild
    ? [.package(url: "https://github.com/swiftwasm/JavaScriptKit.git", from: "0.63.0")]
    : []
// swift-crypto (Apache-2.0): ChaCha20-Poly1305, HKDF and HMAC for EngineNet's connect tokens and
// packet encryption (docs/Networking.md, "Encrypted, authenticated connections"). On Apple
// platforms it is a thin layer over CryptoKit; elsewhere (Linux, Windows) it compiles its
// vendored BoringSSL. Not in WebAssembly builds: its resource bundles' accessors import Foundation,
// which links ICU's data back in (+43 MB, see docs/wasm-spike.md "Size"); browser clients connect to
// secure servers over wss:// instead (TLS, and the connect token).
let cryptoPackages: [Package.Dependency] = wasmBuild ? [] : [.package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"6.0.0")]
let cryptoDependencies: [Target.Dependency] = wasmBuild ? [] : [.product(name: "Crypto", package: "swift-crypto")]
// EngineDB: PostgreSQL persistence for dedicated servers (docs/Server.md "Database"), over
// PostgresNIO (vapor/postgres-nio, MIT; swift-nio, swift-nio-ssl, swift-log...). Only server-side
// targets link it (GameRunner, the DBChaos harness; exported servers through the EngineDB
// product), never Engine itself: not in WebAssembly builds (browsers never talk to the database),
// and not on Windows, where DedicatedServer doesn't run yet.
#if os(Windows)
let databaseEnabled = false
#else
let databaseEnabled = !wasmBuild
#endif
let databasePackages: [Package.Dependency] = databaseEnabled ? [
    .package(url: "https://github.com/vapor/postgres-nio.git", from: "1.21.0"),
    // Already in the graph through postgres-nio; named here for the account service's HTTP server.
    .package(url: "https://github.com/apple/swift-nio.git", from: "2.65.0"),
    .package(url: "https://github.com/apple/swift-nio-ssl.git", from: "2.27.0"),
] : []
let databaseDependencies: [Target.Dependency] = databaseEnabled ? ["EngineDB"] : []
let databaseProducts: [Product] = databaseEnabled ? [.library(name: "EngineDB", targets: ["EngineDB"]), .library(name: "AcroAuth", targets: ["AcroAuth"]),
                                                      .executable(name: "AcroLoginServer", targets: ["AcroLoginServer"])] : []
let databaseTargets: [Target] = databaseEnabled ? [
    .target(name: "EngineDB", dependencies: ["Engine", .product(name: "PostgresNIO", package: "postgres-nio"),
                                             // The GM endpoint's TLS front (docs/LiveOps.md).
                                             .product(name: "NIOCore", package: "swift-nio"), .product(name: "NIOPosix", package: "swift-nio"),
                                             .product(name: "NIOSSL", package: "swift-nio-ssl")]),
    // The kill -9 chaos harness for the database stores (Scripts/db-chaos.sh).
    .executableTarget(name: "DBChaos", dependencies: ["EngineDB", "Engine"]),
    .testTarget(name: "EngineDBTests", dependencies: ["EngineDB", "Engine"]),
    // The account service (docs/Accounts.md, ACRO_NEEDS 15): accounts, sessions, characters, bans,
    // realms and connect tokens over an HTTPS JSON API. A separate server process
    // (AcroLoginServer); never linked into the engine, game clients or web builds.
    // Argon2id password hashing: the reference implementation (P-H-C/phc-winner-argon2 20190702,
    // CC0 / Apache-2.0), vendored, portable C (ref.c, no SIMD), optimized in debug builds too.
    .target(name: "CArgon2", exclude: ["LICENSE"], cSettings: [.headerSearchPath("src")] + argon2CFlags),
    .target(name: "AcroAuth", dependencies: [
        "EngineDB", "Engine", "CArgon2",
        .product(name: "PostgresNIO", package: "postgres-nio"),
        .product(name: "NIOCore", package: "swift-nio"), .product(name: "NIOPosix", package: "swift-nio"),
        .product(name: "NIOHTTP1", package: "swift-nio"), .product(name: "NIOSSL", package: "swift-nio-ssl"),
    ] + cryptoDependencies),
    .executableTarget(name: "AcroLoginServer", dependencies: ["AcroAuth"]),
    .testTarget(name: "AcroAuthTests", dependencies: ["AcroAuth", "EngineDB", "Engine", .product(name: "PostgresNIO", package: "postgres-nio")]),
] : []
// Bot clients and load testing (docs/Server.md "Load testing", ACRO_NEEDS 34): AcroBotKit (headless
// network bots, the swarm, the load-test runner and its report, the server-side load-test world)
// and the AcroBots executable. POSIX only (processes, sockets, the dedicated server), like EngineDB.
let botsEnabled = databaseEnabled
let botProducts: [Product] = botsEnabled ? [.executable(name: "AcroBots", targets: ["AcroBots"])] : []
let botDependencies: [Target.Dependency] = botsEnabled ? ["AcroBotKit"] : []
let botTargets: [Target] = botsEnabled ? [
    .target(name: "AcroBotKit", dependencies: ["Engine", "EngineMCP"]),
    .executableTarget(name: "AcroBots", dependencies: ["AcroBotKit", "Engine"]),
    .testTarget(name: "AcroBotTests", dependencies: ["AcroBotKit", "Engine", "EngineMCP"]),
] : []
// CQuic: QUIC for the WebTransport server and native client (docs/Networking.md "WebTransport"),
// a small C layer over ngtcp2 + ngtcp2_crypto_ossl loaded at run time (vendored headers only), so
// nothing links them. Not in WebAssembly builds (browsers have WebTransport built in).
let quicTargets: [Target] = wasmBuild ? [] : [
    .target(name: "CQuic", exclude: ["vendor/ngtcp2/COPYING"], cSettings: [.headerSearchPath("vendor")],
            linkerSettings: [.linkedLibrary("dl", .when(platforms: [.linux]))])
]
let quicDependencies: [Target.Dependency] = wasmBuild ? [] : ["CQuic"]
let webDependencies: [Target.Dependency] = wasmBuild
    ? [.product(name: "JavaScriptKit", package: "JavaScriptKit")]
    : []

// WebAssembly spike: a player with SampleGame linked in, built only with ENGINE_WASM=1.
let wasmSpikeTargets: [Target] = wasmBuild
    ? [.executableTarget(name: "WasmPlayer", dependencies: ["Engine", "SampleGame"], path: "Spikes/WasmPlayer",
                       swiftSettings: [.enableExperimentalFeature("Extern")] + wasmFoundationSettings),
       // Browser check of CanvasWindow, input, gamepads and WebAudioDevice (see Spikes/WebInputSmoke/main.swift).
       .executableTarget(name: "WebInputSmoke", dependencies: ["EngineBackends", "EngineAudio"] + webDependencies,
                         path: "Spikes/WebInputSmoke", exclude: ["index.html", "smoke.mjs"], swiftSettings: wasmFoundationSettings),
       // Browser client of the NetZone transport check (see Spikes/WebNetClient/main.swift).
       .executableTarget(name: "WebNetClient", dependencies: ["NetZoneKit", "EngineNet"] + webDependencies,
                         path: "Spikes/WebNetClient", exclude: ["index.html", "check.mjs", "game-check.mjs"], swiftSettings: wasmFoundationSettings),
       // WebGPU backend smoke test: renders frames in a browser (see Spikes/WebGPUSmoke/main.swift).
       .executableTarget(name: "WebGPUSmoke", dependencies: ["EngineRendering", "EngineMeshBuild", "EngineUI", "EngineBackends"] + webDependencies,
                         path: "Spikes/WebGPUSmoke", exclude: ["web"], swiftSettings: wasmFoundationSettings)]
    : []
// Codec, PNG/zlib and layout checks whose output must match between a native and a wasm32 build
// (see Spikes/WasmPortabilityCheck/main.swift). ENGINE_WASM_CHECK=1 adds it to a native build.
// The NetZone tool (native only: sockets). Its zone logic is NetZoneKit, which the browser client shares.
let netZoneTargets: [Target] = wasmBuild ? [] : [.executableTarget(name: "NetZone", dependencies: ["NetZoneKit", "EngineNet", "EngineScene", "EngineCore"], linkerSettings: windowsLinkerSettings)]
let wasmCheckTargets: [Target] = wasmBuild || ProcessInfo.processInfo.environment["ENGINE_WASM_CHECK"] != nil
    ? [.executableTarget(name: "WasmPortabilityCheck", dependencies: ["Engine", "CZlib"], path: "Spikes/WasmPortabilityCheck",
                         swiftSettings: wasmFoundationSettings)]
    : []

let package = Package(
    name: "Acro",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "Engine", type: engineProductType, targets: engineModules),
        .library(name: "EngineMCP", targets: ["EngineMCP"]),
        .executable(name: "Demo", targets: ["Demo"]),
        .executable(name: "Editor", targets: ["Editor"]),
        .executable(name: "GameRunner", targets: ["GameRunner"]),
    ] + databaseProducts + botProducts,
    dependencies: webPackages + cryptoPackages + databasePackages,
    // `as [Target]`: without it Swift 6.0's type checker gives up on this expression.
    targets: vulkanTargets + databaseTargets + botTargets + wasmSpikeTargets + wasmCheckTargets + netZoneTargets + wasiFoundationTargets + quicTargets + ([
        zlibModule,
        // Vendored stb_truetype (public domain): font parsing, kerning and SDF glyph rasterization.
        .target(name: "CStbTrueType"),
        // Vendored stb_image v2.30 (public domain): PNG/JPEG/TGA/HDR decoding from memory.
        .target(name: "CStbImage"),
        // Vendored audio: miniaudio (device output on Linux/Windows), stb_vorbis and dr_mp3
        // (decoders); public domain / MIT-0. See Sources/CAudio/LICENSES.md.
        .target(
            name: "CAudio",
            exclude: ["LICENSES.md"],
            linkerSettings: [.linkedLibrary("dl", .when(platforms: [.linux])), .linkedLibrary("pthread", .when(platforms: [.linux])),
                             .linkedLibrary("m", .when(platforms: [.linux]))]
        ),
        // Vendored texture block compression: bc7enc / bc7decomp (MIT or public domain), Convection
        // Texture Tools' BC6H kernels (MIT) and Arm's astc-encoder 5.7.0 library sources (Apache-2.0). See Sources/CTextureCodec/LICENSES.md.
        .target(
            name: "CTextureCodec",
            exclude: ["LICENSES.md", "vendor/bc7enc/LICENSE", "vendor/astcenc/LICENSE.txt", "vendor/cvtt/LICENSE.txt"],
            cSettings: textureCodecCFlags,
            // Only 4x4 blocks are used: smaller per-block working sets.
            cxxSettings: [.define("ASTCENC_BLOCK_MAX_TEXELS", to: "16")] + textureCodecCXXFlags + textureCodecWasmFlags
        ),
        .target(name: "EngineCore", dependencies: zlibDependency + ["CStbImage"] + wasiFoundationDependency, resources: [.copy("Shaders"), .copy("Fonts")],
                swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        .target(name: "EngineScene", dependencies: ["EngineCore"], swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        .target(name: "EngineGraphics", dependencies: ["EngineCore"] + textureCodecDependency, swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineBackends", dependencies: ["EngineGraphics"] + backendDependencies + webDependencies, swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // UI/Icons: Lucide icon paths (ISC), see its LICENSES.md.
        .target(name: "EngineText", dependencies: ["EngineScene", "EngineGraphics", "CStbTrueType"], exclude: ["UI/Icons/LICENSES.md"],
                swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        .target(name: "EnginePhysics", dependencies: ["EngineScene", "EngineGraphics"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineAudio", dependencies: ["EngineScene", "CAudio"] + webDependencies, swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineAssets", dependencies: ["EnginePhysics", "EngineAudio"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // The Mesh Builder's algorithms (sculpting, looks, AO, LOD, foliage...) and the importers
        // that run them. Nothing below Engine depends on it, so it compiles alongside EngineRendering.
        .target(name: "EngineMeshBuild", dependencies: ["EngineAssets"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // WebAssembly: the browser's WebSocket (JavaScriptKit) is the client transport.
        .target(name: "EngineNet", dependencies: ["EnginePhysics"] + zlibDependency + webDependencies + cryptoDependencies + quicDependencies, swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineUI", dependencies: ["EngineText", "EngineBackends", "EnginePhysics"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineRendering", dependencies: ["EngineAssets", "EngineText"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // EngineMCP (Foundation only) lets any game host an MCP server (`EngineConfig.mcp`).
        .target(
            name: "Engine",
            dependencies: ["EngineRendering", "EngineMeshBuild", "EngineUI", "EngineNet", "EngineBackends", "EngineAudio", "EngineMCP"] + backendDependencies + webDependencies,
            // WebAssembly: no processes, dynamic loading or Docker. Exporting and building or loading
            // game modules are editor-side; a web build links its game statically.
            exclude: wasmBuild ? ["Packaging/GameExporter.swift", "Packaging/GameExporterDocker.swift", "Packaging/GameServerExport.swift", "GameModule/GameModuleBuilder.swift",
                                  "GameModule/GameModuleFastBuild.swift", "GameModule/GameModuleLoader.swift"] : [],
            swiftSettings: engineSwiftSettings,
            linkerSettings: windowsLinkerSettings
        ),
        .executableTarget(
            name: "Demo",
            dependencies: ["Engine"] + wasiFoundationDependency,
            resources: [.copy("Shaders"), .copy("Models")],
            swiftSettings: wasmFoundationSettings,
            linkerSettings: windowsLinkerSettings
        ),
        // A Model Context Protocol server (JSON-RPC, stdio and Streamable HTTP transports, JSON
        // Schemas from Codable types). Foundation only, so games can embed it too.
        // WebAssembly: no sockets, stdio relay or URLSession; only the protocol core is built.
        .target(name: "EngineMCP", dependencies: wasiFoundationDependency, exclude: wasmBuild ? ["MCPStdioRelay.swift", "Socket.swift", "MCPHTTPTransport.swift", "MCPStdioTransport.swift"] : []),
        // The in-engine editor: its logic in EditorCore and the builder tabs' modules (unit-tested
        // by EditorTests), and a thin executable that runs it (`swift run Editor [scene.json]`).
        .target(name: "EditorCore", dependencies: ["Engine", "EngineMCP"], linkerSettings: windowsLinkerSettings),
        // The builder tabs, in modules that depend only on EditorCore so release builds compile
        // them in parallel (EditorCore/EditorBuilders.swift). EditorBuilders registers them all.
        .target(name: "EditorBuildersMesh", dependencies: ["EditorCore", "Engine", "EngineMCP"], linkerSettings: windowsLinkerSettings),
        .target(name: "EditorBuildersWorld", dependencies: ["EditorCore", "Engine"], linkerSettings: windowsLinkerSettings),
        .target(name: "EditorBuilders2D", dependencies: ["EditorCore", "Engine", "EngineMCP"], linkerSettings: windowsLinkerSettings),
        .target(name: "EditorBuildersAnimation", dependencies: ["EditorCore", "Engine"], linkerSettings: windowsLinkerSettings),
        .target(name: "EditorBuildersLogic", dependencies: ["EditorCore", "Engine"], linkerSettings: windowsLinkerSettings),
        // Instruments: the built-in CC0 sampled instruments (VCSL, VSCO 2 CE), see Instruments/LICENSE.md.
        .target(name: "EditorBuildersAudio", dependencies: ["EditorCore", "Engine"], resources: [.copy("Instruments")],
                linkerSettings: windowsLinkerSettings),
        .target(name: "EditorBuilders", dependencies: editorBuilderModules.map { .target(name: $0) } + ["EditorCore"],
                linkerSettings: windowsLinkerSettings),
        .executableTarget(name: "Editor", dependencies: ["EditorCore", "EditorBuilders", "Engine"], linkerSettings: windowsLinkerSettings + exportsSymbols),
        // A game as a game module: built as a target (not a product: a `.dynamic` product would
        // link its own copy of Engine) and linked into a shared library by GameModuleBuilder,
        // which the editor (`--game SampleGame`) and GameRunner load. See README "Game modules".
        .target(name: "SampleGame", dependencies: ["Engine"], swiftSettings: wasmFoundationSettings),
        // Orbfall: a peg-clearing arcade game (the project at ~/Games/Peggle).
        .target(name: "Orbfall", dependencies: ["Engine"]),
        // A shared zone for checking network transports end to end (UDP, WebSocket, IPv4 / IPv6):
        // `swift run NetZone check`, `NetZone server`, `NetZone client <url>`. See docs/Networking.md.
        .target(name: "NetZoneKit", dependencies: ["EngineNet"] + wasiFoundationDependency, swiftSettings: wasmFoundationSettings,
                linkerSettings: windowsLinkerSettings),
        // Runs a game module standalone: `swift run GameRunner SampleGame [scene.json]`.
        .executableTarget(name: "GameRunner", dependencies: ["Engine"] + databaseDependencies + botDependencies, linkerSettings: windowsLinkerSettings + exportsSymbols),
        // A changed version of SampleGame for GameModuleTests' reload test (linked like it).
        .target(name: "GameModuleTestFixture", dependencies: ["Engine"], path: "Tests/GameModuleTestFixture"),
        // A game made of two targets for GameModuleReloadTests: the game target and a library target it uses.
        .target(name: "GameModuleTestLibrary", dependencies: ["Engine"], path: "Tests/GameModuleTestLibrary"),
        .target(name: "GameModuleTestMultiTarget", dependencies: ["Engine", "GameModuleTestLibrary"], path: "Tests/GameModuleTestMultiTarget"),
        // A game of only scripts, no entry point of its own, for ScriptRegistryTests.
        .target(name: "GameModuleTestScriptsOnly", dependencies: ["Engine"], path: "Tests/GameModuleTestScriptsOnly"),
        // ENGINE_VULKAN lets GPU tests (ComputeTests) run on the Vulkan backend too.
        .testTarget(name: "EngineTests", dependencies: ["Engine", "CZlib", "NetZoneKit"], resources: [.copy("Resources")],
                    swiftSettings: vulkanEnabled ? [.define("ENGINE_VULKAN")] : []),
        .testTarget(name: "EditorTests", dependencies: ["EditorCore", "EditorBuilders", "Engine", "EngineMCP"] + editorBuilderModules.map { .target(name: $0) },
                    linkerSettings: exportsSymbols),
        .testTarget(name: "EngineMCPTests", dependencies: ["EngineMCP"]),
    ] as [Target])
)
