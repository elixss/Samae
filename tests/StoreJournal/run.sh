#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../.."
binary="$(mktemp "${TMPDIR:-/tmp}/samae-store-journal.XXXXXX")"
trap 'rm -f "$binary"' EXIT
xcrun swiftc Sources/Core/PreferenceFileTransaction.swift tests/StoreJournal/main.swift -o "$binary"
"$binary"
