#!/usr/bin/env bash
set -euo pipefail

PROJECT="${PROJECT:-StarterSwiftUIApp.xcodeproj}"
SCHEME="${SCHEME:-StarterSwiftUIApp}"
CONFIGURATION="${CONFIGURATION:-Debug}"
SIMULATOR_NAME="${SIMULATOR_NAME:-iPhone 17 Pro}"
BUNDLE_ID="${BUNDLE_ID:-com.example.starterswiftuiapp}"
DERIVED_DATA_PATH="${DERIVED_DATA_PATH:-$PWD/build/DerivedData}"
SCREENSHOT_PATH="${SCREENSHOT_PATH:-$PWD/build/screenshots/${SCHEME}.png}"
OPEN_SIMULATOR="${OPEN_SIMULATOR:-1}"
SCREENSHOT_DELAY="${SCREENSHOT_DELAY:-3}"

if [[ -z "${DEVELOPER_DIR:-}" && -d "/Applications/Xcode.app/Contents/Developer" ]]; then
  if ! xcodebuild -version >/dev/null 2>&1; then
    export DEVELOPER_DIR="/Applications/Xcode.app/Contents/Developer"
  fi
fi

if ! xcodebuild -version >/dev/null 2>&1; then
  echo "xcodebuild is not available from the active developer directory." >&2
  echo "Install Xcode, then run one of:" >&2
  echo "  sudo xcode-select -s /Applications/Xcode.app/Contents/Developer" >&2
  echo "  export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer" >&2
  exit 1
fi

if ! SIMCTL_DEVICES="$(xcrun simctl list devices available 2>&1)"; then
  echo "$SIMCTL_DEVICES" >&2
  if [[ "$SIMCTL_DEVICES" == *"license"* || "$SIMCTL_DEVICES" == *"License"* ]]; then
    echo "Accept the Xcode license, then rerun this script:" >&2
    echo "  sudo xcodebuild -license" >&2
  else
    echo "simctl is not available. A full Xcode installation is required to launch iOS simulators." >&2
  fi
  exit 1
fi

SIMULATOR_PATTERN="$(printf '%s\n' "$SIMULATOR_NAME" | sed 's/[][\/.^$*+?{}()|]/\\&/g')"
DEVICE_UDID="$(
  printf "%s\n" "$SIMCTL_DEVICES" |
    sed -nE "s/^[[:space:]]+${SIMULATOR_PATTERN} \\(([0-9A-Fa-f-]+)\\).*/\\1/p" |
    head -n 1
)"

if [[ -z "$DEVICE_UDID" ]]; then
  echo "Could not find an available simulator named '$SIMULATOR_NAME'." >&2
  echo "Available iOS simulators:" >&2
  xcrun simctl list devices available | sed -n '/-- iOS /,/-- /p' >&2
  exit 1
fi

mkdir -p "$(dirname "$SCREENSHOT_PATH")"

echo "Building $SCHEME for $SIMULATOR_NAME..."
xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration "$CONFIGURATION" \
  -destination "platform=iOS Simulator,id=$DEVICE_UDID" \
  -derivedDataPath "$DERIVED_DATA_PATH" \
  build

APP_PATH="$DERIVED_DATA_PATH/Build/Products/${CONFIGURATION}-iphonesimulator/${SCHEME}.app"
if [[ ! -d "$APP_PATH" ]]; then
  echo "Build succeeded, but the app bundle was not found at $APP_PATH." >&2
  exit 1
fi

echo "Booting $SIMULATOR_NAME ($DEVICE_UDID)..."
xcrun simctl boot "$DEVICE_UDID" >/dev/null 2>&1 || true
xcrun simctl bootstatus "$DEVICE_UDID" -b

if [[ "$OPEN_SIMULATOR" == "1" ]]; then
  open -a Simulator --args -CurrentDeviceUDID "$DEVICE_UDID" || true
fi

echo "Installing and launching $BUNDLE_ID..."
xcrun simctl install "$DEVICE_UDID" "$APP_PATH"
xcrun simctl launch "$DEVICE_UDID" "$BUNDLE_ID"

sleep "$SCREENSHOT_DELAY"
xcrun simctl io "$DEVICE_UDID" screenshot "$SCREENSHOT_PATH"
echo "Screenshot saved to $SCREENSHOT_PATH"
