# empty

Use this package when a generic position typed over an Element needs a value that stands for "no element at all": a zero-element input, container or case that other packages build behaviour on (an empty renderer, an empty iterator).

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/empty", branch: "main")`
- `.product(name: "Empty", package: "empty")`
- `.product(name: "Empty Test Support", package: "empty")`

## Products

- `Empty` (library)
- `Empty Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Empty

- `Empty` (struct)

### Empty_Test_Support

- `Empty.Laws` (enum)

## Laws

- `Empty.Laws.interchangeability(_:_:)`
- `Empty.Laws.layout()`
