# token

Use this package when you need a value for one lexed Swift token: what kind it is and the source range it covers.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/token", branch: "main")`
- `.product(name: "Token", package: "token")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Token` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Token

- `Token` (struct)
- `Token.Keyword` (enum)
- `Token.Kind` (enum)
