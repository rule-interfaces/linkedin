import IETF_RFC_9110
public import LinkedIn

extension LinkedIn.Organization {
    public static func invented(_ number: Int64) -> Self {
        Self(id: LinkedIn.Organization.ID(rawValue: number), name: "Page \(number)", vanity: "page-\(number)")
    }
}
