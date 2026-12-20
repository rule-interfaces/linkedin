import IETF_RFC_9110
public import LinkedIn

extension LinkedIn.Post {
    public static func invented(_ number: Int64, video: LinkedIn.Video.ID?) -> Self {
        Self(
            id: LinkedIn.Post.ID(rawValue: "urn:li:share:\(number)"),
            content: video.map { LinkedIn.Post.Content(media: .init(id: $0)) },
            created: 1_765_400_000_000 + number
        )
    }
}
