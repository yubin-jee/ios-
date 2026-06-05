# Starter SwiftUI App

This is a greenfield iPhone and iPad SwiftUI scaffold with a shared Xcode scheme named `StarterSwiftUIApp`.

## Build and Launch

```sh
./scripts/build-and-launch.sh
```

The script uses these defaults:

- Project: `StarterSwiftUIApp.xcodeproj`
- Scheme: `StarterSwiftUIApp`
- Configuration: `Debug`
- Simulator: `iPhone 17 Pro`
- Bundle ID: `com.example.starterswiftuiapp`

Override any value with an environment variable:

```sh
SIMULATOR_NAME="iPad Pro 11-inch (M4)" ./scripts/build-and-launch.sh
```

If `xcodebuild` reports that the active developer directory is Command Line Tools, install Xcode and run one of:

```sh
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
```

The build script also auto-selects `/Applications/Xcode.app/Contents/Developer` when Xcode exists there and the active developer directory cannot run `xcodebuild`.
