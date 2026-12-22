#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import LinkedIn
    import LinkedIn_HTTP_Client
    import Testing

    extension Allocations {
        static let version: LinkedIn.Version = "202512"

        static let client = HTTP.Client(send: { _ throws(HTTP.Client.Error) in throw .unreachable })

        // CEILING: The client holds both origins and each header it puts on a request.
        @Test
        func `LinkedIn.client(access:version:over:) by hand`() {
            Self.record("LinkedIn.client(access:version:over:)", expected: 20) {
                do { Benchmark.consume(try LinkedIn.client(access: "a", version: Self.version, over: Self.client)) } catch {}
            }
        }
    }
#endif
