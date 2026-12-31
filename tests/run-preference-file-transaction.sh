#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
output="$(mktemp "${TMPDIR:-/tmp}/samae-prefs-transaction.XXXXXX")"
trap 'rm -f "$output"' EXIT
xcrun swiftc Sources/Core/PreferenceFileTransaction.swift \
  tests/PreferenceFileTransaction/main.swift -o "$output"
"$output"
xcrun swiftc -typecheck Sources/Core/PreferenceFileTransaction.swift \
  Sources/Core/PlistStore.swift Sources/Core/StoredFile.swift \
  tests/PreferenceFileTransaction/PlistStoreStubs.swift
