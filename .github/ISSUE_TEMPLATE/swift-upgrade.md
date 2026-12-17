---
name: Swift/Xcode Version Upgrade
about: Migrate to the next version of Swift
title: 'Update to Swift __ or Xcode __'
labels: migration
assignees: vsanthanam

---

**Complete the following checklist**

Every upgrade, including patch releases:

- [ ] Confirm the hosted runner image ships the new Xcode before merging (see [actions/runner-images](https://github.com/actions/runner-images/releases))
- [ ] Update `.swift-version`, `Benchmarks/.swift-version`, and `Fuzzer/.swift-version`
- [ ] Update the default version in `.scripts/xcode-select`, and the version passed to it in `ci.yaml`, `release.yaml`, and `release-artifacts.yaml`
- [ ] Update the newest SDK or simulator version in each Xcode build matrix in `ci.yaml`
- [ ] Update `toolchain` and `xcode` for the newest Swift version in the macOS, Ubuntu, and Windows build and test jobs in `ci.yaml`
- [ ] Update `toolchain`, `sdk`, `url`, and `checksum` for the newest Swift version in the WebAssembly and Android build and test jobs in `ci.yaml`
- [ ] If CodeQL supports the new Xcode, update the runner and Xcode version in `codeql.yaml`
- [ ] If any action reference changed, regenerate `.github/workflows/actions.lock` with `gh actions-lock`
- [ ] Update `LastUpgradeCheck`, `LastSwiftUpdateCheck`, and `CreatedOnToolsVersion` in `JBird.xcodeproj`
- [ ] Update the Xcode badge in the README
- [ ] Run `mise run check`, `mise run test`, and `mise run validate-docc` with the new toolchain

When adding a new Swift version:

- [ ] Make necessary changes to framework source code, gating anything that needs the new compiler behind `#if compiler(>=__)`
- [ ] Copy `Package.swift` to `Package@swift-__.swift` for the previous version, then update `swift-tools-version` and the `swift-syntax` requirement in `Package.swift`
- [ ] Update `swift-tools-version` in `Benchmarks/Package.swift` and `Fuzzer/Package.swift`
- [ ] Update `SWIFT_VERSION` in `JBird.xcodeproj`, and keep its Swift feature flags in sync with the package manifests
- [ ] Refresh `Package.resolved`
- [ ] Add the new version to each `swift` matrix in `ci.yaml`, and decide which platforms build and run tests
- [ ] For a new major version of Xcode, update the runner labels in `ci.yaml`, `release.yaml`, `release-artifacts.yaml`, and `publish-website.yaml`
- [ ] If needed, update the Android NDK, `android-api`, and `emulator-api` in `ci.yaml`
- [ ] If needed, update `swiftformat` and `swiftlint` in `mise.toml` to releases that support the new version
- [ ] Revisit toolchain workarounds: `--build-system native` in the DocC scripts and `release-artifacts.yaml`, and `--disable-experimental-prebuilts` in the WebAssembly and Android jobs
- [ ] Update the Swift version badge and the toolchain support table in the README
- [ ] Re-record benchmarks with `mise run benchmark:record`

When dropping a Swift version:

- [ ] Delete its `Package@swift-__.swift` manifest
- [ ] Remove it from each `swift` matrix in `ci.yaml`
- [ ] Remove `#if compiler(>=__)` checks that are now always true, along with their fallbacks
- [ ] Update the Swift version badge and the toolchain support table in the README

When changing minimum platform versions:

- [ ] Change `platforms` in `Package.swift`, each `Package@swift-__.swift`, `Benchmarks/Package.swift`, and `Fuzzer/Package.swift`
- [ ] Change the deployment targets in `JBird.xcodeproj` and in `.scripts/build-*-xcode`
- [ ] Update `@available` declarations
- [ ] Update the oldest simulator version in each Xcode build matrix in `ci.yaml`
- [ ] Update the platform table in the README
