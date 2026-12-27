# tiktok-api

TikTok's API v2 as one typed interface: each call is one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/tiktok-api", branch: "main")`
- `.product(name: "Tik Tok", package: "tiktok-api")`
- `.product(name: "Tik Tok HTTP Client", package: "tiktok-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Tik Tok Test Support", package: "tiktok-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Tik Tok` (library)
- `Tik Tok HTTP Client` (library)
- `Tik Tok Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Tik_Tok

- `Tik Tok` (enum)
- `Tik Tok.API` (struct)
- `Tik Tok.API.Interface` (protocol)
- `Tik Tok.App` (struct)
- `Tik Tok.Data` (typealias)
- `Tik Tok.Error` (struct)
- `Tik Tok.Error.Envelope` (struct)
- `Tik Tok.Error.Grant` (struct)
- `Tik Tok.Failure` (enum)
- `Tik Tok.Failure.Refusal` (struct)
- `Tik Tok.Failure.Refusal.Body` (typealias)
- `Tik Tok.Failure.Refusal.Buffer` (typealias)
- `Tik Tok.Failure.Refusal.Failure` (typealias)
- `Tik Tok.Failure.Refusal.Input` (typealias)
- `Tik Tok.Failure.Refusal.Output` (typealias)
- `Tik Tok.OAuth` (enum)
- `Tik Tok.OAuth.API` (struct)
- `Tik Tok.OAuth.API.Interface` (protocol)
- `Tik Tok.OAuth.Consent` (struct)
- `Tik Tok.OAuth.Grant` (struct)
- `Tik Tok.OAuth.Grant.Kind` (enum)
- `Tik Tok.OAuth.Token` (struct)
- `Tik Tok.Post` (enum)
- `Tik Tok.Post.API` (struct)
- `Tik Tok.Post.API.Interface` (protocol)
- `Tik Tok.Post.Creator` (struct)
- `Tik Tok.Post.ID` (struct)
- `Tik Tok.Post.Privacy` (struct)
- `Tik Tok.Post.Publish` (struct)
- `Tik Tok.Post.Publish.Interface` (protocol)
- `Tik Tok.Post.Status` (struct)
- `Tik Tok.Post.Status.State` (struct)
- `Tik Tok.Post.Upload` (struct)
- `Tik Tok.Post.Video` (struct)
- `Tik Tok.Post.Video.Info` (struct)
- `Tik Tok.Post.Video.Source` (struct)
- `Tik Tok.Upload` (struct)
- `Tik Tok.Upload.Bytes` (struct)
- `Tik Tok.Upload.Bytes.Body` (typealias)
- `Tik Tok.Upload.Bytes.Buffer` (typealias)
- `Tik Tok.Upload.Bytes.Failure` (typealias)
- `Tik Tok.Upload.Bytes.Input` (typealias)
- `Tik Tok.Upload.Bytes.Output` (typealias)
- `Tik Tok.Upload.Interface` (protocol)
- `Tik Tok.Upload.Range` (struct)
- `Tik Tok.Upload.Receipt` (enum)
- `Tik Tok.Upload.Receipt.Reply` (struct)
- `Tik Tok.Upload.Receipt.Reply.Body` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Buffer` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Failure` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Input` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Output` (typealias)
- `TikTok` (typealias)

### Tik_Tok_Test_Support

- `Tik Tok.API.Laws` (enum)

## Operations

### `Tik Tok.OAuth.API`

- `token(_:)`: `POST /v2/oauth/token/`

### `Tik Tok.Post.Publish`

- `creator()`: `POST /v2/post/publish/creator_info/query/`
- `start(_:)`: `POST /v2/post/publish/video/init/`
- `status(_:)`: `POST /v2/post/publish/status/fetch/`

### `Tik Tok.Upload`

- `send(_:range:type:to:)`: `PUT {part}`

## Laws

- `` `Tik Tok`.API.Laws.answers(_:_:at:as:) ``
- `` `Tik Tok`.API.Laws.reads(_:) ``
