# id24.tr-ios-sdk-spm

### Swift Package Manager

In Xcode go to Project -> Your Project Name -> `Package Dependencies` -> Tap *Plus*. Insert url:

```
https://github.com/2sworks/id24.tr-ios-sdk-spm
```

Or adding it to the `dependencies` of your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/2sworks/id24.tr-ios-sdk-spm", exact: "3.3.2-26")
]
```

<!-- identify.sh:bagimliliklar:baslangic -->
### Dependencies

- `OpenSSL`: https://github.com/krzyzanowskim/OpenSSL.git, `exact: "3.6.5000"`
- `WebRTC`: https://github.com/stasel/WebRTC.git, `exact: "153.0.0"`

Uygulamanız ya da başka bir paketiniz bunlardan birinin listedeki kurala uymayan bir sürümünü isterse SPM paketleri çözemez.
<!-- identify.sh:bagimliliklar:bitis -->
