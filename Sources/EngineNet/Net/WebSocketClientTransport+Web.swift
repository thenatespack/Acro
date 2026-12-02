// Networking (ACRO_NEEDS item 4): the browser's WebSocket as a NetTransport, for WebAssembly
// builds (browsers can't send UDP). Same API as the native WebSocketClientTransport
// (WebSocketTransport.swift): `init(url:)`, `server`, `state`. Messages arrive through the
// socket's `onmessage` (the browser's event loop runs between frames) and wait in a queue that
// `receive` drains, so the transport is polled like every other one.

#if os(WASI) && canImport(JavaScriptKit)
import JavaScriptKit

public final class WebSocketClientTransport: NetTransport {
    public enum Failure: Error, Equatable {
        case url(String)
        case unsupported
        case socket(String)
    }

    public enum State: Equatable, Sendable {
        case connecting
        case open
        case closed(String)
    }

    /// The server's peer id (pass it to `NetClient`).
    public let server = PeerID(1)
    public let url: WebSocketURL
    /// wss:// is TLS (see `NetTransport.isChannelSecure`).
    public func isChannelSecure(_ peer: PeerID) -> Bool { url.secure }
    public private(set) var state: State = .connecting

    private let socket: JSObject
    private var queued: [[UInt8]] = []
    private var inbox: [NetDatagram] = []
    private var handlers: [JSClosure] = []

    /// Opens `url` (`ws://` or `wss://`; a page served over https can only open wss://).
    /// `verifyCertificate` is ignored: the browser decides.
    public init(url text: String, verifyCertificate: Bool = true) throws {
        guard let url = WebSocketURL(text) else { throw Failure.url(text) }
        self.url = url
        guard let constructor = JSObject.global.WebSocket.function else { throw Failure.unsupported }
        socket = constructor.new(url.description, WebSocketProtocol.subprotocol)
        socket.binaryType = "arraybuffer"
        let onOpen = JSClosure { [weak self] _ in
            self?.opened()
            return .undefined
        }
        let onMessage = JSClosure { [weak self] arguments in
            guard let self, let data = arguments.first?.object?.data.object,
                  data.byteLength.number != nil else { return .undefined }
            let array = JSTypedArray<UInt8>(unsafelyWrapping: JSObject.global.Uint8Array.function!.new(data))
            let bytes = array.withUnsafeBytes { Array($0) }
            if bytes.count <= NetLimits.maxDatagramSize { self.inbox.append(NetDatagram(from: self.server, bytes: bytes)) }
            return .undefined
        }
        let onClose = JSClosure { [weak self] arguments in
            let event = arguments.first?.object
            let code = event?.code.number.map { Int($0) } ?? 0
            let reason = event?.reason.string ?? ""
            self?.closed("closed (\(code)\(reason.isEmpty ? "" : ": \(reason)"))")
            return .undefined
        }
        let onError = JSClosure { [weak self] _ in
            self?.closed("the connection failed")
            return .undefined
        }
        handlers = [onOpen, onMessage, onClose, onError]
        socket.onopen = .object(onOpen)
        socket.onmessage = .object(onMessage)
        socket.onclose = .object(onClose)
        socket.onerror = .object(onError)
    }

    deinit {
        socket.onopen = .null
        socket.onmessage = .null
        socket.onclose = .null
        socket.onerror = .null
        _ = socket.close!()
    }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard peer == server else { return }
        switch state {
        case .open: transmit(bytes)
        case .connecting:
            queued.append(bytes)
            if queued.count > 64 { queued.removeFirst(queued.count - 64) }
        case .closed: break
        }
    }

    public func receive() -> [NetDatagram] {
        defer { inbox.removeAll() }
        return inbox
    }

    public func close() {
        _ = socket.close!()
        if state != .closed("closed") { closed("closed") }
    }

    private func opened() {
        guard state == .connecting else { return }
        state = .open
        for bytes in queued { transmit(bytes) }
        queued = []
    }

    private func closed(_ why: String) {
        if case .closed = state { return }
        state = .closed(why)
    }

    private func transmit(_ bytes: [UInt8]) {
        _ = socket.send!(JSTypedArray<UInt8>(bytes).jsValue)
    }
}
#endif
