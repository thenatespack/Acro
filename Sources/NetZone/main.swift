import Foundation
import EngineCore
import EngineScene
import EngineNet
import NetZoneKit

// NetZone: checks the network transports end to end (ACRO_NEEDS item 4, docs/Networking.md
// "Transports"). Native only; the browser client is Spikes/WebNetClient.
//
//   NetZone check
//       in one process: a server on UDP and WebSocket (dual-stack) and four clients, UDP and
//       WebSocket over IPv4 and IPv6 loopback, each of which has to see the three others walk.
//       Exits non-zero on a failure. Windows CI runs it.
//   NetZone server [--udp 7777] [--ws 7778] [--host ::] [--cert chain.pem --key key.pem] [--duration s]
//       a zone server taking UDP clients and WebSocket clients (wss:// with --cert / --key).
//   NetZone client <udp://host:port | ws://host:port/ | wss://host:port/> [--label name]
//                  [--duration s] [--expect n] [--insecure]
//       walks a player in a circle and prints what it sees once a second (one JSON line);
//       with --expect, exits 0 once n other players were seen walking (1 after --duration).

func log(_ line: String) {
    FileHandle.standardOutput.write(Data((line + "\n").utf8))
}

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data(("NetZone: " + message + "\n").utf8))
    exit(2)
}

var arguments = Array(CommandLine.arguments.dropFirst())
let command = arguments.isEmpty ? "help" : arguments.removeFirst()

@MainActor func option(_ name: String) -> String? {
    guard let index = arguments.firstIndex(of: name) else { return nil }
    guard index + 1 < arguments.count else { fail("\(name) needs a value") }
    let value = arguments[index + 1]
    arguments.removeSubrange(index...(index + 1))
    return value
}

@MainActor func flag(_ name: String) -> Bool {
    guard let index = arguments.firstIndex(of: name) else { return false }
    arguments.remove(at: index)
    return true
}

/// A fixed 60 Hz loop on the wall clock until `body` returns false or `duration` passes.
@MainActor
func run(duration: Double?, _ body: (_ time: Double, _ dt: Double) -> Bool) {
    let start = Date()
    let dt = 1.0 / 60.0
    var tick = 0
    while true {
        let time = Double(tick) * dt
        if let duration, time >= duration { return }
        let wait = time - Date().timeIntervalSince(start)
        if wait > 0 { Thread.sleep(forTimeInterval: wait) }
        if !body(time, dt) { return }
        tick += 1
    }
}

@MainActor
func makeClientTransport(_ url: String, insecure: Bool) throws -> (any NetTransport, PeerID) {
    if url.hasPrefix("udp://") {
        guard let (host, port) = NetAddress.splitEndpoint(String(url.dropFirst(6)).trimmingCharacters(in: CharacterSet(charactersIn: "/")),
                                                          defaultPort: NetZone.defaultUDPPort) else { fail("bad address \(url)") }
        let transport = try UDPTransport.dualStack()
        return (transport, try transport.peer(host: host, port: port))
    }
    let transport = try WebSocketClientTransport(url: url, verifyCertificate: !insecure)
    return (transport, transport.server)
}

@MainActor
func serve() throws {
    let host = option("--host") ?? "::"
    let udpPort = UInt16(option("--udp") ?? "\(NetZone.defaultUDPPort)") ?? NetZone.defaultUDPPort
    let wsPort = UInt16(option("--ws") ?? "\(NetZone.defaultWebSocketPort)") ?? NetZone.defaultWebSocketPort
    let cert = option("--cert"), key = option("--key")
    let duration = option("--duration").flatMap(Double.init)
    let certificate: NetTLSCertificate?
    switch (cert, key) {
    case let (cert?, key?): certificate = NetTLSCertificate(certificateChainPath: cert, privateKeyPath: key)
    case (nil, nil): certificate = nil
    default: fail("--cert and --key go together")
    }
    let udp = try UDPTransport(host: host, port: udpPort)
    let web = try WebSocketServerTransport(host: host, port: wsPort, certificate: certificate)
    let zone = NetZone.Server(transport: MultiTransport([udp, web]))
    zone.log = { log("[server] \($0)") }
    log("NetZone server: UDP \(udp.localAddress), WebSocket \(web.isSecure ? "wss" : "ws")://\(web.localAddress)/")
    var nextReport = 1.0
    var failuresShown = 0
    run(duration: duration) { time, _ in
        zone.update(time: time)
        if time >= nextReport {
            nextReport += 1
            let players = zone.players.keys.sorted().map { id -> String in
                let name = zone.labels[id] ?? "?"
                let p = zone.world.get(Transform.self, for: zone.players[id]!)?.position ?? Vec3(0, 0, 0)
                return "\(name) #\(id.value) (\(String(format: "%.1f, %.1f", p.x, p.z)))"
            }
            log("[server] \(String(format: "%.0f", time)) s: \(players.joined(separator: ", "))")
            for failure in web.recentFailures.dropFirst(failuresShown) { log("[server] websocket: \(failure)") }
            failuresShown = web.recentFailures.count
        }
        return true
    }
}

@MainActor
func client() throws {
    let label = option("--label") ?? "native"
    let duration = option("--duration").flatMap(Double.init) ?? 30
    let expect = option("--expect").flatMap(Int.init)
    let insecure = flag("--insecure")
    guard let url = arguments.first else { fail("client needs a server URL (udp://host:port, ws://host:port/ or wss://...)") }
    let (transport, server) = try makeClientTransport(url, insecure: insecure)
    let zone = NetZone.Client(transport: transport, server: server, label: label)
    var nextReport = 1.0
    var passed = false
    run(duration: duration) { time, dt in
        zone.update(dt: dt)
        if time >= nextReport {
            nextReport += 1
            log(zone.reportJSON())
        }
        if case .disconnected(let reason) = zone.client.state { fail("disconnected: \(reason)") }
        if let expect, zone.movingOthers().count >= expect {
            passed = true
            log(zone.reportJSON())
            log("PASS \(label) saw \(zone.movingOthers().joined(separator: ", ")) walk")
            return false
        }
        return true
    }
    if expect != nil, !passed { fail("\(label) saw \(zone.movingOthers().count) walking players, expected \(expect!)") }
}

@MainActor
func check() throws -> Bool {
    var ok = true
    func expect(_ condition: Bool, _ what: String) {
        log("\(condition ? "PASS" : "FAIL") \(what)")
        if !condition { ok = false }
    }
    // Pure checks (the same code builds sockaddrs on every platform).
    expect(NetAddress(host: "::1", port: 1)?.isLoopback == true, "::1 parses as IPv6 loopback")
    expect(NetAddress(host: "127.0.0.1", port: 7)?.mappedToIPv6.host == "::ffff:127.0.0.1", "IPv4-mapped IPv6")
    expect(WebSocketProtocol.acceptKey(for: "dGhlIHNhbXBsZSBub25jZQ==") == "s3pPLMBiTxaQ9kYGzzhZRbK+xOo=", "RFC 6455 accept key")
    if let address = NetAddress(host: "fe80::1%3", port: 9000) {
        let bytes = address.sockaddrBytes(NetAddress.SockaddrLayout.current)
        let back = bytes.withUnsafeBytes { NetAddress(sockaddr: $0, layout: NetAddress.SockaddrLayout.current) }
        expect(back == address, "sockaddr_in6 round trip (\(address))")
    }

    // A server on both transports, dual-stack.
    let udp = try UDPTransport.dualStack()
    let web = try WebSocketServerTransport(host: udp.isIPv6 ? "::" : "0.0.0.0", port: 0)
    expect(udp.isIPv6, "UDP server socket is dual-stack (bound to \(udp.localAddress))")
    let zone = NetZone.Server(transport: MultiTransport([udp, web]))
    zone.log = { log("  [server] \($0)") }

    var clients: [NetZone.Client] = []
    func addUDP(_ host: String, _ label: String) throws {
        let transport = try UDPTransport(host: host.contains(":") ? "::1" : "127.0.0.1")
        clients.append(NetZone.Client(transport: transport, server: try transport.peer(host: host, port: udp.port), label: label))
    }
    func addWeb(_ url: String, _ label: String) throws {
        let transport = try WebSocketClientTransport(url: url)
        clients.append(NetZone.Client(transport: transport, server: transport.server, label: label))
    }
    try addUDP("127.0.0.1", "udp-ipv4")
    try addWeb("ws://127.0.0.1:\(web.port)/", "ws-ipv4")
    if udp.isIPv6 {
        try addUDP("::1", "udp-ipv6")
        try addWeb("ws://[::1]:\(web.port)/", "ws-ipv6")
    }
    let others = clients.count - 1
    var seconds = 0.0
    run(duration: 15) { time, dt in
        zone.update(time: time)
        for client in clients { client.update(dt: dt) }
        seconds = time
        return !clients.allSatisfy { $0.movingOthers().count >= others }
    }
    for client in clients {
        log("  \(client.reportJSON())")
        expect(client.movingOthers().count >= others, "\(client.label) saw \(client.movingOthers().count) of \(others) others walk")
    }
    expect(web.stats.upgraded >= 2, "WebSocket server upgraded \(web.stats.upgraded) connections")
    log("(\(String(format: "%.1f", seconds)) s)")
    return ok
}

do {
    switch command {
    case "server": try MainActor.assumeIsolated { try serve() }
    case "client": try MainActor.assumeIsolated { try client() }
    case "check":
        let ok = try MainActor.assumeIsolated { try check() }
        log(ok ? "NetZone check passed" : "NetZone check FAILED")
        exit(ok ? 0 : 1)
    default:
        log("usage: NetZone check | server [--udp port] [--ws port] [--host ::] [--cert pem --key pem] | client <url> [--label name] [--expect n]")
    }
} catch {
    fail("\(error)")
}
