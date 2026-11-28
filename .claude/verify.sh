#!/usr/bin/env bash
set -euo pipefail

npx --no-install tsc --noEmit -p .
npx --no-install eslint src
