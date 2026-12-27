#!/bin/sh
# Reproducible unsigned build of the iPhone18,2/24B156 RemoteCall slice.
# Xcode's generic iOS destination builds SwiftPM dependencies as arm64 even
# when the app target requests arm64e; -arch keeps the full graph consistent.
set -eu

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
derived_path=${SAMAE_DERIVED_DATA:-"$project_root/DerivedData/17PM"}

exec xcodebuild -quiet \
  -project "$project_root/Samae.xcodeproj" \
  -scheme Samae -configuration Release -sdk iphoneos -arch arm64e \
  -derivedDataPath "$derived_path" CODE_SIGNING_ALLOWED=NO build
