#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import LinkedIn
    import Testing

    extension Allocations {
        static let post: LinkedIn.Post.ID = "urn:li:share:9"

        // CEILING: The address holds its text and the parts of the URI read from it.
        @Test
        func `LinkedIn.Post.ID.address by hand`() {
            Self.record("LinkedIn.Post.ID.address", expected: 5) { Benchmark.consume(Self.post.address) }
        }

        // CEILING: A route holds its coder, and its literal path parts.
        @Test
        func `LinkedIn routes by hand`() {
            Self.record("LinkedIn.Organizations.Access.route", expected: 3) { Benchmark.consume(LinkedIn.Organizations.Access.route) }
            Self.record("LinkedIn.Organizations.Retrieve.route", expected: 2) { Benchmark.consume(LinkedIn.Organizations.Retrieve.route) }
            Self.record("LinkedIn.Posts.Create.route", expected: 2) { Benchmark.consume(LinkedIn.Posts.Create.route) }
            Self.record("LinkedIn.Posts.List.route", expected: 2) { Benchmark.consume(LinkedIn.Posts.List.route) }
            Self.record("LinkedIn.Tokens.Exchange.route", expected: 2) { Benchmark.consume(LinkedIn.Tokens.Exchange.route) }
            Self.record("LinkedIn.Uploads.Send.route", expected: 1) { Benchmark.consume(LinkedIn.Uploads.Send.route) }
            Self.record("LinkedIn.Videos.Finalize.route", expected: 2) { Benchmark.consume(LinkedIn.Videos.Finalize.route) }
            Self.record("LinkedIn.Videos.Initialize.route", expected: 2) { Benchmark.consume(LinkedIn.Videos.Initialize.route) }
            Self.record("LinkedIn.Videos.Retrieve.route", expected: 2) { Benchmark.consume(LinkedIn.Videos.Retrieve.route) }
        }
    }
#endif
