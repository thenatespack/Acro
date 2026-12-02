// Networking: where a client connects, as one string (`GameRunner --connect`, the exported
// player's `--connect`, the web player's `?server=`): `host:port` or `udp://host:port` for UDP,
// `ws://host:port/path` or `wss://...` for WebSocket. `clientTransport` opens the transport
// for it: UDP natively; WebSocket natively (TCP / TLS) and in browsers (the browser's
// WebSocket, the only one there).

/// A server's address for a client: UDP or WebSocket.
public enum NetServerAddress: Equatable, Sendable, CustomStringConvertible {
    case udp(host: String, port: UInt16)
    case webSocket(WebSocketURL)

    public enum Failure: Error, Equatable, CustomStringConvertible {
        case unparsable(String)
        case unsupported(String)

        public var description: String {
            switch self {
            case .unparsable(let text): "'\(text)' isn't a server address: use host:port (UDP), ws://host:port or wss://host:port"
            case .unsupported(let why): why
            }
        }
    }

    /// `ws://` / `wss://` URLs, `udp://host:port`, or `host:port` (IPv6 in brackets: `[::1]:7777`).
    public init?(_ text: String) {
        if text.hasPrefix("ws://") || text.hasPrefix("wss://") {
            guard let url = WebSocketURL(text) else { return nil }
            self = .webSocket(url)
            return
        }
        var rest = Substring(text)
        if rest.hasPrefix("udp://") { rest = rest.dropFirst(6) }
        while rest.hasSuffix("/") { rest = rest.dropLast() }
        guard let colon = rest.lastIndex(of: ":"), let port = UInt16(rest[rest.index(after: colon)...]) else { return nil }
        var host = rest[..<colon]
        if host.hasPrefix("[") && host.hasSuffix("]") {
            host = host.dropFirst().dropLast()
        } else if host.contains(":") {
            return nil // a bare IPv6 address needs brackets to tell the port apart
        }
        guard !host.isEmpty else { return nil }
        self = .udp(host: String(host), port: port)
    }

    public var isWebSocket: Bool {
        if case .webSocket = self { return true }
        return false
    }

    public var description: String {
        switch self {
        case .udp(let host, let port): host.contains(":") ? "[\(host)]:\(port)" : "\(host):\(port)"
        case .webSocket(let url): url.description
        }
    }

    /// Opens a client transport to this server and returns it with the server's peer id (for
    /// `NetClient`). `verifyCertificate`: check a wss:// server's certificate (native only;
    /// turn off for self-signed test certificates; browsers always check).
    public func clientTransport(verifyCertificate: Bool = true) throws -> (transport: any NetTransport, server: PeerID) {
        switch self {
        case .webSocket(let url):
            #if (os(WASI) && canImport(JavaScriptKit)) || canImport(Darwin) || canImport(Glibc) || canImport(Musl) || os(Windows)
            let transport = try WebSocketClientTransport(url: url.description, verifyCertificate: verifyCertificate)
            return (transport, transport.server)
            #else
            throw Failure.unsupported("WebSocket isn't available on this platform")
            #endif
        case .udp(let host, let port):
            #if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || os(Windows)
            let transport = try UDPTransport.dualStack()
            return (transport, try transport.peer(host: host, port: port))
            #else
            throw Failure.unsupported("a browser can't send UDP: connect with ws://\(description) or wss:// (the server's --ws-port)")
            #endif
        }
    }
}
