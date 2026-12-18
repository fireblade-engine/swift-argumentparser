# swift-argumentparser

[swift-argument-parser](https://github.com/apple/swift-argument-parser) as a Swift package for the [Fireblade](https://github.com/fireblade-engine) engine. The unmodified upstream source is the submodule `Vendor/swift-argument-parser`; this repo adds the manifest and a dynamic product.

```swift
.package(url: "https://github.com/fireblade-engine/swift-argumentparser.git", exact: "<version>")
```

| Product | Use |
| :--- | :--- |
| `ArgumentParser` | Static link. Every build except the Windows development build, including shipped games. |
| `ArgumentParserDynamic` | The same module as a dynamic library. Only the Windows development build uses it, so that the engine, the editor and game plugins share one copy (a DLL exports a module's symbols only through a dynamic product of the module's own package). |

The module is still `ArgumentParser`. Versions follow upstream: `1.8.2xx` packages swift-argument-parser 1.8.2 (`PATCH` is the upstream patch times 100 plus a revision). Upstream's plugins and examples are not offered.

## License

This repo is MIT licensed ([LICENSE](LICENSE)). swift-argument-parser is Apache 2.0 licensed with Runtime Library Exception ([Vendor/swift-argument-parser/LICENSE.txt](Vendor/swift-argument-parser/LICENSE.txt)); ship both license texts with a product that uses it, for example as "This product uses Fireblade and swift-argument-parser, available under the following licenses: ...".
