# StarterApp

A minimal, CLI-first SwiftUI starter app targeting **iPhone and iPad**.

The Xcode project is **not committed** — it is generated from `Project.swift` with
[Tuist](https://tuist.dev). This keeps the repo clean and avoids `.pbxproj` merge
conflicts. Apple's `xcodebuild` drives the actual build.

## Requirements

- macOS with Xcode 15+
- [Tuist](https://tuist.dev): `brew install --cask tuist` (or `mise use -g tuist`)

## Layout

```
Project.swift                       # Tuist manifest (source of truth)
Tuist.swift                         # Tuist config (Xcode/Swift versions)
Sources/StarterApp/
  StarterAppApp.swift               # @main App entry
  ContentView.swift                 # Root view (counter demo)
  Models/CounterStore.swift         # ObservableObject model
  Resources/Assets.xcassets         # App icon / accent color
Tests/StarterAppTests/              # Unit tests
scripts/build-and-launch.sh         # Generate + build + launch on a simulator
```

## Build & launch

Wire `scripts/build-and-launch.sh` to your editor's **Build** action, or run:

```bash
./scripts/build-and-launch.sh
```

Override defaults via env vars:

```bash
SCHEME=StarterApp \
CONFIGURATION=Debug \
SIMULATOR="iPhone 15" \
BUNDLE_ID=com.example.StarterApp \
./scripts/build-and-launch.sh
```

### What the script runs

```bash
tuist generate --no-open
xcodebuild -workspace StarterApp.xcworkspace -scheme StarterApp \
  -configuration Debug \
  -destination "platform=iOS Simulator,id=<UDID>" \
  -derivedDataPath build build
xcrun simctl boot <UDID>
xcrun simctl install <UDID> build/Build/Products/Debug-iphonesimulator/StarterApp.app
xcrun simctl launch <UDID> com.example.StarterApp
```

## Validation loop

Start narrow, then widen:

```bash
# 1. Smallest check — project generates cleanly
tuist generate --no-open

# 2. Build for one simulator (fast feedback)
xcodebuild -workspace StarterApp.xcworkspace -scheme StarterApp \
  -destination "platform=iOS Simulator,name=iPhone 15" build

# 3. Run unit tests
xcodebuild -workspace StarterApp.xcworkspace -scheme StarterApp \
  -destination "platform=iOS Simulator,name=iPhone 15" test
```
