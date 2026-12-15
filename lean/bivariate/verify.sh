#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lake env lean --version
mapfile -t deps < <(awk '/^import Mathlib\./{print $2}' EP634/*.lean | LC_ALL=C sort -u)
lake exe cache get "${deps[@]}"
lake env python3 verify.py
