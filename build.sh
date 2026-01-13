#!/bin/bash

APP_NAME="QuickRecordButton"
BUNDLE_DIR="${APP_NAME}.app"
CONTENTS_DIR="${BUNDLE_DIR}/Contents"
MACOS_DIR="${CONTENTS_DIR}/MacOS"
RESOURCES_DIR="${CONTENTS_DIR}/Resources"

# Create directories
mkdir -p "${MACOS_DIR}"
mkdir -p "${RESOURCES_DIR}"

# Compile Swift files
SDK_PATH=$(xcrun --show-sdk-path)
swiftc -o "${MACOS_DIR}/${APP_NAME}" \
    QuickRecordButton/main.swift \
    QuickRecordButton/AppDelegate.swift \
    -sdk "$SDK_PATH" \
    -target arm64-apple-macosx14.0 \
    -framework Cocoa \
    -framework ApplicationServices

# Copy Info.plist
cp QuickRecordButton/Info.plist "${CONTENTS_DIR}/Info.plist"

echo "Build complete: ${BUNDLE_DIR}"
echo "Run with: open ${BUNDLE_DIR}"
