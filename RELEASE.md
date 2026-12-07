# Distribution release steps

This repo (`ravelin-core-ios-xcframework-distribution`) publishes the Swift Package Manager binary target for merchants.

**Prepared version:** 3.0.0. The tag is not cut until the checksum below is the digest of the uploaded zip.

**Still published:** 2.0.1. Leave that zip, tag, and `RavelinCore.json` entry in place. Apps that deploy below iOS 15 stay on **2.0.1**.

Minimum iOS for 3.0.0 is **15.0**.

Integrators may use 3.0.0 with **dynamic embedded framework** linking (default, same embed as 2.0.1) or **mergeable** linking (optional). Both are supported.

`RavelinCore.json` is the Carthage version map. Ravelin3DS has no equivalent file. Keep it when tagging Core.

From 3.0.0 the cloud repo directory uses a `v` prefix: `release/v#{s.version}/`, the same as Ravelin3DS 3.0.0 and later. Core 2.0.0 and 2.0.1 stay at `release/#{s.version}/` with no prefix. The git tag stays `3.0.0`, with no `v`. The prefix is only the cloud path.

---

## Publishing 3.0.0

### 1. Build the XCFramework

In `ravelin-core-ios/RavelinCore`:

```bash
./create_xcframework.sh --mergeable
```

Confirm `RavelinCore.xcframework.spm-notes.txt` records `RAVELINCORE_MERGEABLE=YES (device archive only)`.

The script also writes `RavelinCore.framework.dSYM.zip` (device slice only) next to the XCFramework zip. That file is not part of the public zip. Keep it in the private release archive. Send it when an integrator asks for crash symbolication. Do not upload it to the public cloud repo.

Recorded for this build:

- XCFramework SHA256: pending. Copy from `spm-notes.txt` into `Package.swift` before tagging.
- SDK-BUILD-ID: pending. Copy from the device slice after the build-id refresh.
- Device dSYM SHA256: pending.
- Device dSYM UUIDs: pending.

### 2. Upload to cloud repo

Upload `RavelinCore.xcframework.zip` to:

```
https://ravelin.mycloudrepo.io/public/repositories/core-ios/release/v3.0.0/RavelinCore.xcframework.zip
```

Leave `.../release/2.0.1/` in place. That directory has no `v` prefix.

### 3. Update Package.swift

`swift-tools-version` is 5.5 so `.iOS(.v15)` resolves. Platform is iOS 15. Binary target:

```swift
.binaryTarget(
    name: "RavelinCore",
    url: "https://ravelin.mycloudrepo.io/public/repositories/core-ios/release/v3.0.0/RavelinCore.xcframework.zip",
    checksum: "<SHA256 from spm-notes.txt>"
)
```

The checksum currently in `Package.swift` is a placeholder (`REPLACE_WITH_SHA256_FROM_SPM_NOTES`). Replace it with the 64-character hex digest. Do not tag while the placeholder is still there.

### 4. Tag and push

```bash
git add Package.swift RavelinCore.json RELEASE.md README.md
git commit -m "Release 3.0.0"
git tag 3.0.0
git push origin main --tags
```

The distribution tag is `3.0.0`, with no `v` prefix. Source tags in `ravelin-core-ios` use the `v` prefix (`v3.0.0`).

### 5. CocoaPods

Publish `RavelinCore` podspec version `3.0.0` to `https://github.com/unravelin/Specs.git` with `ios.deployment_target = '15.0'`.

```ruby
pod 'RavelinCore', '~> 3.0.0', :source => 'https://github.com/unravelin/Specs.git'
```

Keep the 2.0.1 podspec. Its source URL stays `release/#{s.version}/`. The 3.0.0 podspec uses `release/v#{s.version}/`.

**Link models:** dynamic (embed and sign, default) or mergeable (`MERGED_BINARY_TYPE` on the app target). See the Core iOS guide.

---

## Leave published

- **2.0.1** and earlier zips, tags, JSON entries, and podspecs. Apps below iOS 15 stay on 2.0.1.
- The device dSYM zip. It is not part of the public cloud repo.
