import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn {
    // UNFROZEN: a record of LinkedIn's answer that gains fields, such as the commentary.
    @Coded(nulls: .omitted)
    public struct Post: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        public var content: Content?
        @Named("createdAt")
        public var created: Int64?

        public init(id: ID, content: Content?, created: Int64?) {
            self.id = id
            self.content = content
            self.created = created
        }
    }
}

extension LinkedIn.Post {
    public var video: LinkedIn.Video.ID? { content?.media?.id }
}

extension LinkedIn.Post.ID {
    public var address: IETF.RFC.`3986`.URI {
        var address = "https://www.linkedin.com/feed/update/"
        address.reserveCapacity(address.utf8.count + rawValue.utf8.count + 1)
        address += rawValue
        address += "/"
        return IETF.RFC.`3986`.URI(unchecked: address)
    }
}
