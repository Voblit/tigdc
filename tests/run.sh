#!/usr/bin/env bash
# Build test. Then run selftest.89z on a calculator or emulator.
cd "$(dirname "$0")"
../bin/tigdc selftest.d -o selftest && echo "BUILD OK: run selftest.89z"
