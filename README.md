# linkedin

LinkedIn's REST API as one typed interface: each call is one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/linkedin", branch: "main")`
- `.product(name: "LinkedIn", package: "linkedin")`
- `.product(name: "LinkedIn HTTP Client", package: "linkedin")`
- `.product(name: "LinkedIn Test Support", package: "linkedin")`

## Products

- `LinkedIn` (library)
- `LinkedIn HTTP Client` (library)
- `LinkedIn Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### LinkedIn

- `LinkedIn` (enum)
- `LinkedIn.API` (struct)
- `LinkedIn.API.Interface` (protocol)
- `LinkedIn.Action` (struct)
- `LinkedIn.Consent` (struct)
- `LinkedIn.Credential` (struct)
- `LinkedIn.Elements` (struct)
- `LinkedIn.Error` (struct)
- `LinkedIn.Error.Fields` (struct)
- `LinkedIn.Failure` (enum)
- `LinkedIn.Failure.Refusal` (struct)
- `LinkedIn.Failure.Refusal.Body` (typealias)
- `LinkedIn.Failure.Refusal.Buffer` (typealias)
- `LinkedIn.Failure.Refusal.Failure` (typealias)
- `LinkedIn.Failure.Refusal.Input` (typealias)
- `LinkedIn.Failure.Refusal.Output` (typealias)
- `LinkedIn.Header` (struct)
- `LinkedIn.Header.Body` (typealias)
- `LinkedIn.Header.Buffer` (typealias)
- `LinkedIn.Header.Failure` (typealias)
- `LinkedIn.Header.Input` (typealias)
- `LinkedIn.Header.Output` (typealias)
- `LinkedIn.Organization` (struct)
- `LinkedIn.Organization.Access` (struct)
- `LinkedIn.Organization.Access.Query` (struct)
- `LinkedIn.Organization.ID` (struct)
- `LinkedIn.Organization.Role` (struct)
- `LinkedIn.Organization.State` (struct)
- `LinkedIn.Organizations` (struct)
- `LinkedIn.Organizations.Interface` (protocol)
- `LinkedIn.Post` (struct)
- `LinkedIn.Post.Content` (struct)
- `LinkedIn.Post.Content.Media` (struct)
- `LinkedIn.Post.Create` (struct)
- `LinkedIn.Post.Distribution` (struct)
- `LinkedIn.Post.Distribution.Feed` (enum)
- `LinkedIn.Post.ID` (struct)
- `LinkedIn.Post.Lifecycle` (enum)
- `LinkedIn.Post.Query` (struct)
- `LinkedIn.Post.Query.Order` (enum)
- `LinkedIn.Post.Visibility` (enum)
- `LinkedIn.Posts` (struct)
- `LinkedIn.Posts.Interface` (protocol)
- `LinkedIn.Token` (struct)
- `LinkedIn.Token.Grant` (struct)
- `LinkedIn.Token.Grant.Kind` (enum)
- `LinkedIn.Tokens` (struct)
- `LinkedIn.Tokens.Interface` (protocol)
- `LinkedIn.URN` (struct)
- `LinkedIn.Upload` (struct)
- `LinkedIn.Upload.Part` (struct)
- `LinkedIn.Upload.Part.Tag` (struct)
- `LinkedIn.Uploads` (struct)
- `LinkedIn.Uploads.Interface` (protocol)
- `LinkedIn.Version` (struct)
- `LinkedIn.Video` (struct)
- `LinkedIn.Video.Finalize` (struct)
- `LinkedIn.Video.Finalize.Request` (struct)
- `LinkedIn.Video.ID` (struct)
- `LinkedIn.Video.Initialize` (struct)
- `LinkedIn.Video.Initialize.Request` (struct)
- `LinkedIn.Video.Status` (struct)
- `LinkedIn.Videos` (struct)
- `LinkedIn.Videos.Interface` (protocol)

### LinkedIn_Test_Support

- `LinkedIn.API.Laws` (enum)

## Operations

### `LinkedIn.Organizations`

- `access(_:)`: `GET /`
- `retrieve(id:)`: `GET /`

### `LinkedIn.Posts`

- `create(_:)`: `POST /`
- `list(_:)`: `GET /`

### `LinkedIn.Tokens`

- `exchange(_:)`: `POST /`

### `LinkedIn.Uploads`

- `send(to:_:)`: `PUT {address}`

### `LinkedIn.Videos`

- `initialize(_:)`: `POST /`
- `finalize(_:)`: `POST /`
- `retrieve(id:)`: `GET /{id}`

## Laws

- `LinkedIn.API.Laws.answers(_:_:at:as:)`
- `LinkedIn.API.Laws.reads(_:)`
