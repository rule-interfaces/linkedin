import IETF_RFC_9110
public import LinkedIn

extension LinkedIn.Organizations {
    public static func holding(_ pages: [LinkedIn.Organization]) -> Self {
        Self(
            access: { input throws(LinkedIn.Failure) in
                LinkedIn.Elements(
                    elements: pages.map {
                        LinkedIn.Organization.Access(organization: $0.urn, target: nil, role: input.query.role, state: input.query.state)
                    }
                )
            },
            retrieve: { input throws(LinkedIn.Failure) in
                guard let page = pages.first(where: { $0.id == input.id }) else {
                    throw .refused(LinkedIn.Error(code: "NOT_FOUND", message: "Organization \(input.id) not found"), .notFound)
                }
                return page
            }
        )
    }
}
