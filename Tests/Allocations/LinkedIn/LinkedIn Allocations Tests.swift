#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_3986
    import LinkedIn
    import LinkedIn_Test_Support
    import Testing

    extension Allocations {
        static let post: LinkedIn.Post.ID = "urn:li:share:9"

        // CEILING: The address holds its text and the parts of the URI read from it.
        @Test
        func `LinkedIn.Post.ID.address by hand`() {
            Self.record("LinkedIn.Post.ID.address", expected: 5) { Benchmark.consume(Self.post.address) }
        }

        // CEILING: The address holds its text and the parts of the URI read from it; the form writes that
        // text field by field, each name and value percent encoded.
        @Test
        func `LinkedIn.Consent.address by hand`() {
            let consent = LinkedIn.Consent(client: "a", redirect: IETF.RFC.`3986`.URI(unchecked: "a"), state: "a", scopes: ["a"])
            Self.record("LinkedIn.Consent.address", expected: 23) { do { Benchmark.consume(try consent.address) } catch {} }
        }

        // CEILING: A URN holds its text, which is longer than a string keeps in place.
        @Test
        func `LinkedIn.Organization.urn by hand`() {
            let organization = LinkedIn.Organization(id: 1, name: "a", vanity: "a")
            Self.record("LinkedIn.Organization.urn", expected: 1) { Benchmark.consume(organization.urn) }
        }

        // CEILING: The list it returns is one; the pages it is counted against make their own answer to the
        // access query and the URN in it.
        @Test
        func `LinkedIn.Organizations.administered() by hand`() {
            let organizations = LinkedIn.Organizations.holding([LinkedIn.Organization(id: 1, name: "a", vanity: "a")])
            Self.record("LinkedIn.Organizations.administered()", expected: 3) {
                do { Benchmark.consume(try await organizations.administered()) } catch {}
            }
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
