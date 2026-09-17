#!/bin/sh
# Builds "Pixel Weather.app" — a native macOS app (Swift + WebKit) wrapping index.html.
# Needs Xcode or the Command Line Tools (swiftc). Re-run after editing index.html or app/main.swift.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
APP="$DIR/Pixel Weather.app"
BUILD="$DIR/build"
mkdir -p "$BUILD"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

echo "Compiling..."
swiftc -O -swift-version 5 -target arm64-apple-macos11.0 -o "$BUILD/PixelWeather-arm64" "$DIR/app/main.swift"
if swiftc -O -swift-version 5 -target x86_64-apple-macos11.0 -o "$BUILD/PixelWeather-x86_64" "$DIR/app/main.swift" 2>/dev/null; then
  lipo -create -output "$APP/Contents/MacOS/PixelWeather" "$BUILD/PixelWeather-arm64" "$BUILD/PixelWeather-x86_64"
  echo "Universal binary (Apple Silicon + Intel)"
else
  cp "$BUILD/PixelWeather-arm64" "$APP/Contents/MacOS/PixelWeather"
  echo "Apple Silicon binary"
fi

cp "$DIR/index.html" "$APP/Contents/Resources/index.html"
cp "$DIR/icon.icns"  "$APP/Contents/Resources/icon.icns"

cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Pixel Weather</string>
  <key>CFBundleDisplayName</key><string>Pixel Weather</string>
  <key>CFBundleIdentifier</key><string>com.ryanwalsh.pixel-weather</string>
  <key>CFBundleVersion</key><string>2.0</string>
  <key>CFBundleShortVersionString</key><string>2.0</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleExecutable</key><string>PixelWeather</string>
  <key>CFBundleIconFile</key><string>icon</string>
  <key>LSMinimumSystemVersion</key><string>11.0</string>
  <key>NSPrincipalClass</key><string>NSApplication</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSHumanReadableCopyright</key><string>Weather data by Open-Meteo.com</string>
</dict>
</plist>
PLIST

# Ad-hoc signature: Apple Silicon refuses to run unsigned binaries
codesign --force --sign - "$APP" >/dev/null 2>&1 || true
touch "$APP"
echo "Built: $APP"
