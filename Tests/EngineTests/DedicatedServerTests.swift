#if canImport(Darwin) || canImport(Glibc)
import Foundation
import Testing
@testable import Engine
@testable import EngineBackends
@testable import EngineCore
@testable import EngineGraphics
@testable import EngineNet
@testable import EngineScene

// The dedicated server (docs/Server.md): the fixed tick, typed messages a game module
// registers, avatars, the health endpoint, the graceful shutdown, structured logs, the server
// export's generated package; and the null graphics backend.

/// A request a game module registers (`GameModule.netMessages`): the server answers with a pong.
struct DSPing: NetRequest, Equatable {
    var number: UInt32
    @MainActor func handle(_ context: NetMessageContext) throws {
        DSPing.handled.append((context.client, number, context.player))
        _ = context.reply(DSPong(number: number + 1))
    }
    @MainActor static var handled: [(NetClientID, UInt32, Entity?)] = []
}

struct DSPong: NetMessage, Equatable {
    var number: UInt32
}

@MainActor @Suite(.serialized) struct DedicatedServerTests {
    /// A server on a loopback network and one client with the module's typed messages.
    @MainActor final class Session {
        let network = LoopbackNetwork(conditions: .perfect, seed: 3)
        let server: DedicatedServer
        let client: NetClient
        let clientMessages: NetClientMessages
        var clientEvents: [NetClientEvent] = []
        var lines: [String] { box.lines }
        let box = LineBox()

        init(module: GameModule, clientVersion: UInt32? = nil, options: DedicatedServerOptions = Session.defaultOptions) {
            let world = World()
            world.spawn(Transform(position: Vec3(0, 0, 0)), Name("Prop"))
            let box = self.box
            server = DedicatedServer(world: world, transport: network.makeEndpoint(), options: options, name: "Test",
                                     log: ServerLog(format: .json, write: { box.append($0) }),
                                     protocolVersion: module.netProtocolVersion ?? 1, registerMessages: module.registerServerMessages)
            let serverID = (server.net.transport as! LoopbackTransport).id
            client = NetClient(world: World(), transport: network.makeEndpoint(), server: serverID, salt: 5)
            clientMessages = NetClientMessages(client: client, protocolVersion: clientVersion ?? module.netProtocolVersion ?? 1)
            module.registerClientMessages?(clientMessages)
        }

        static var defaultOptions: DedicatedServerOptions {
            var options = DedicatedServerOptions()
            options.healthPort = nil
            options.avatars = true
            return options
        }

        /// Ticks the server (20 Hz) and the client in lockstep for `seconds` of server time.
        func run(seconds: Double, each: () -> Void = {}) {
            let ticks = Int((seconds * server.options.tickRate).rounded())
            for _ in 0..<ticks {
                each()
                network.now = server.time
                server.step()
                client.update(dt: 1 / server.options.tickRate)
                clientEvents += clientMessages.update()
            }
        }
    }

    final class LineBox: @unchecked Sendable {
        private let lock = NSLock()
        private var stored: [String] = []
        var lines: [String] { lock.withLock { stored } }
        func append(_ line: String) { lock.withLock { stored.append(line) } }
    }

    @Test func moduleRegisteredRequestIsHandledByTheHeadlessServer() throws {
        DSPing.handled = []
        let module = GameModule()
        var pongs: [UInt32] = []
        module.netMessages(protocolVersion: 4, server: { $0.register(DSPing.self) },
                           client: { messages in messages.on(DSPong.self) { pongs.append($0.number) } })
        let session = Session(module: module)
        session.run(seconds: 1)
        #expect(session.server.net.clients.count == 1)
        #expect(session.server.messages.verifiedClients.count == 1)
        #expect(session.clientEvents.contains { if case .connected = $0 { true } else { false } })
        #expect(session.clientMessages.send(DSPing(number: 41)))
        session.run(seconds: 0.5)
        #expect(DSPing.handled.count == 1)
        #expect(DSPing.handled.first?.1 == 41)
        // The handler sees the client's avatar as its player.
        #expect(DSPing.handled.first?.2 == session.server.avatars.values.first)
        #expect(pongs == [42])
        #expect(session.lines.contains { $0.contains("\"event\":\"client.connected\"") && $0.contains("\"client\":1") })
    }

    @Test func clientWithAnotherProtocolVersionNeverConnects() {
        let module = GameModule()
        module.netMessages(protocolVersion: 4, server: { $0.register(DSPing.self) })
        let session = Session(module: module, clientVersion: 3)
        session.run(seconds: 2)
        #expect(session.clientMessages.updateRequired != nil)
        #expect(session.server.avatars.isEmpty)
        #expect(!session.lines.contains { $0.contains("client.connected") })
    }

    @Test func avatarsFollowTheirClientsInputsAndLeaveWithThem() throws {
        let session = Session(module: GameModule())
        var avatarID: EntityID?
        session.run(seconds: 1)
        for case .message(let bytes) in session.clientEvents where bytes.count == 16 {
            func half(_ range: Range<Int>) -> UInt64 { bytes[range].reversed().reduce(0) { $0 << 8 | UInt64($1) } }
            avatarID = EntityID(high: half(0..<8), low: half(8..<16))
        }
        let id = try #require(avatarID)
        let avatar = try #require(session.server.world.entity(for: id))
        let start = try #require(session.server.world.get(Transform.self, for: avatar)).position
        // 2 seconds walking +x at 3 m/s (no colliders: the avatar floats, gravity off).
        session.run(seconds: 2) { _ = session.client.sendInput(NetCharacterInput(move: Vec2(3, 0)).encoded()) }
        let end = try #require(session.server.world.get(Transform.self, for: avatar)).position
        #expect(abs(end.x - start.x - 6) < 0.4)
        #expect(abs(end.y - start.y) < 0.01)
        // The client's replica moved too.
        let replica = try #require(session.client.world.entity(for: id))
        #expect(try #require(session.client.world.get(Transform.self, for: replica)).position.x > start.x + 5)
        // Without input it stops after half a second.
        session.run(seconds: 1)
        let stopped = try #require(session.server.world.get(Transform.self, for: avatar)).position
        session.run(seconds: 0.5)
        #expect(try #require(session.server.world.get(Transform.self, for: avatar)).position == stopped)
        session.client.disconnect()
        session.run(seconds: 0.5)
        #expect(session.server.world.entity(for: id) == nil)
        #expect(session.lines.contains { $0.contains("client.disconnected") })
    }

    @Test func gracefulShutdownDisconnectsClientsAndStopsAccepting() {
        let session = Session(module: GameModule())
        var shutdownHooks = 0
        session.server.onShutdown.append { shutdownHooks += 1 }
        session.run(seconds: 1)
        #expect(session.server.health().clients == 1)
        #expect(session.server.response(method: "GET", path: "/healthz").status == 200)
        session.server.requestStop(reason: "SIGTERM")
        #expect(session.server.response(method: "GET", path: "/healthz").status == 503)
        session.server.shutdown()
        session.server.shutdown()  // once
        #expect(shutdownHooks == 1)
        #expect(session.server.net.clients.isEmpty)
        #expect(session.server.net.maxClients == 0)
        session.network.now += 0.1
        session.client.update(dt: 0.05)
        #expect(session.clientMessages.update().contains { if case .disconnected = $0 { true } else { false } })
        let stopped = session.lines.filter { $0.contains("\"event\":\"server.stopped\"") }
        #expect(stopped.count == 1 && stopped[0].contains("\"reason\":\"SIGTERM\""))
    }

    @Test func runTicksAtTheConfiguredRateAndServesHealth() throws {
        var options = Session.defaultOptions
        options.tickRate = 50
        options.duration = 1.2
        options.healthPort = 0
        options.healthHost = "127.0.0.1"
        let session = Session(module: GameModule(), options: options)
        // A health check from another thread while the loop runs (the endpoint's port is
        // published by a world system once `run` made it).
        final class Probe: @unchecked Sendable {
            let lock = NSLock()
            var port: UInt16 = 0
            var answer: (status: Int, body: String)?
        }
        let probe = Probe()
        let thread = Thread {
            for _ in 0..<100 {
                usleep(20_000)
                let port = probe.lock.withLock { probe.port }
                if port != 0, let answer = ServerHealthEndpoint.get(port: port, timeout: 1) {
                    probe.lock.withLock { probe.answer = answer }
                    return
                }
            }
        }
        thread.start()
        session.server.world.addSystem("test.port", stage: .update) { _ in
            if let endpoint = session.server.healthEndpoint { probe.lock.withLock { probe.port = endpoint.port } }
        }
        let start = DedicatedServer.monotonic()
        let status = try session.server.run()
        let elapsed = DedicatedServer.monotonic() - start
        #expect(status == 0)
        #expect(session.server.tick == 60)
        #expect(elapsed > 1.1 && elapsed < 2.5)
        let answer = try #require(probe.lock.withLock { probe.answer })
        #expect(answer.status == 200)
        let health = try JSONDecoder().decode(DedicatedServerHealth.self, from: Data(answer.body.utf8))
        #expect(health.tickRate == 50 && health.status == "ok" && health.name == "Test")
        #expect(session.lines.first?.contains("\"event\":\"server.started\"") == true)
        #expect(session.lines.last?.contains("\"event\":\"server.stopped\"") == true)
    }

    @Test func optionsParseAndLogLinesAreJSON() throws {
        var options = DedicatedServerOptions()
        var args = ["30", "9000", "text"][...]
        #expect(try options.apply(flag: "--tick-rate") { args.removeFirst() })
        #expect(try options.apply(flag: "--health-port") { args.removeFirst() })
        #expect(try options.apply(flag: "--log") { args.removeFirst() })
        #expect(try options.apply(flag: "--avatars") { "" })
        #expect(try !options.apply(flag: "--pack") { "" })
        #expect(options.tickRate == 30 && options.healthPort == 9000 && options.logFormat == .text && options.avatars)
        #expect(throws: ServerError.self) { _ = try options.apply(flag: "--tick-rate") { "0" } }
        let line = ServerLog.line(level: .info, event: "client.connected", fields: [("client", .int(1)), ("note", .string("a \"b\"\n"))],
                                  format: .json, time: Date(timeIntervalSince1970: 1_700_000_000.25))
        #expect(line == #"{"time":"2023-11-14T22:13:20.250Z","level":"info","event":"client.connected","client":1,"note":"a \"b\"\n"}"#)
        let object = try JSONSerialization.jsonObject(with: Data(line.utf8)) as? [String: Any]
        #expect(object?["note"] as? String == "a \"b\"\n")
        let parsed = try GameServer.Options.parse(["--pack", "x.pack", "--port", "7000", "--no-health"])
        #expect(parsed.pack == "x.pack" && parsed.server.port == 7000 && parsed.server.healthPort == nil)
    }

    @Test func serverExportWritesAHeadlessServerPackage() throws {
        let game = FileManager.default.temporaryDirectory.appendingPathComponent("DedicatedServerTests-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: game) }
        let sources = game.appendingPathComponent("Sources/DSGame")
        try FileManager.default.createDirectory(at: sources, withIntermediateDirectories: true)
        try Data("import Engine\n@_cdecl(\"\(GameModuleABI.entryPoint)\") public func entry(_ m: UnsafeMutableRawPointer) -> Int32 { 1 }\n".utf8)
            .write(to: sources.appendingPathComponent("Game.swift"))
        let engine = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        var options = GameExportOptions(name: "DSGameServer", gameTarget: "DSGame", gamePackage: game, enginePackage: engine,
                                        output: game.appendingPathComponent("Out"), cook: CookOptions(scenes: ["Main.scene"], target: CookTarget(platform: .linux)),
                                        architecture: .arm64, useDocker: true)
        options.server = true
        let exporter = GameExporter(options: options, cookPlan: try AssetCooker.plan(
            database: AssetDatabase(project: try Project.create(at: game.appendingPathComponent("Project"))),
            options: CookOptions(scenes: [sources.appendingPathComponent("Game.swift").path])))
        try exporter.writePlayerPackage()
        #expect(exporter.playerPackage.path.hasSuffix(".build/game-export-server-docker/DSGame"))
        let main = try String(contentsOf: exporter.playerPackage.appendingPathComponent("Sources/Player/main.swift"), encoding: .utf8)
        #expect(main.contains("GameServer.main(module:"))
        let manifest = try String(contentsOf: exporter.playerPackage.appendingPathComponent("Package.swift"), encoding: .utf8)
        #expect(manifest.contains(".executableTarget(name: \"DSGameServer\""))
        #expect(exporter.buildEnvironment == ["ENGINE_HEADLESS=1"])
        #expect(exporter.outputURL.lastPathComponent == "DSGameServer")
        let dockerfile = exporter.serverDockerfile
        #expect(dockerfile.contains("FROM ubuntu:24.04") && dockerfile.contains("EXPOSE 7777/udp 8080/tcp"))
        #expect(dockerfile.contains("HEALTHCHECK") && dockerfile.contains("--check-health") && dockerfile.contains("STOPSIGNAL SIGTERM"))
        #expect(!dockerfile.contains("vulkan") && !dockerfile.contains("libx11"))
        #expect(GameServerExport.imageTag(name: "DSGameServer", architecture: .x86_64) == "dsgame-server:amd64")
        let warnings = GameServerExport.warnings(scenes: [("Main.scene", Data("{\"entities\":[]}".utf8))], sceneOnly: false)
        #expect(warnings.count == 2)
    }

    // MARK: Null backend

    @MainActor final class FramesGame: Game {
        var frames = 0
        var renderer: SceneRenderer!
        func setup(engine: Engine) throws {
            renderer = try SceneRenderer(engine: engine)
            let world = World()
            world.spawn(Transform(position: Vec3(0, 0, 5)), Camera())
            world.spawn(Transform(), MeshRenderer(mesh: .cube))
            world.spawn(Transform(), DirectionalLight())
            engine.world = world
        }
        func update(engine: Engine, dt: Float) {
            frames += 1
            if frames == 5 { engine.quit(reason: "test done") }
        }
        func renderOffscreen(engine: Engine, frame: Frame) { renderer.renderOffscreen(world: engine.world!, engine: engine, frame: frame) }
        func render(engine: Engine, pass: RenderPass) { renderer.draw(pass) }
    }

    @Test func nullBackendRunsAGameWithoutAGPUOrWindow() throws {
        #expect(GraphicsBackend.available.contains(.null))
        var config = EngineConfig(title: "Null", width: 320, height: 200)
        config.backend = .null
        let engine = try Engine(config: config)
        #expect(engine.device.backend == .null)
        let game = FramesGame()
        try engine.run(game)
        #expect(game.frames == 5)
        #expect(engine.quitReason == "test done")
        // Buffers keep what the CPU wrote; readbacks return it.
        let device = NullRenderDevice()
        let buffer = try device.makeBuffer([UInt32(1), 2, 3], usage: .storage)
        try device.updateBuffer(buffer, offset: 4, elements: [UInt32(9)])
        var read: [UInt8] = []
        device.readBack(buffer, offset: 0, length: 12) { read = $0 }
        #expect(read.withUnsafeBytes { Array($0.bindMemory(to: UInt32.self)) } == [1, 9, 3])
        device.captureNextFrame = true
        #expect(try device.beginFrame(framebufferSize: (64, 32)))
        let image = try #require(try device.endFrame())
        #expect(image.width == 64 && image.height == 32)
    }
}
#endif
