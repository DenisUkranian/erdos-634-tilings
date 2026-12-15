#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ $# -eq 0 ]]; then
  set -- angles bivariate
fi
for project in "$@"; do
  case "$project" in
    angles|bivariate) ;;
    *) echo "Choose angles or bivariate." >&2; exit 2 ;;
  esac
  (
    cd "$project"
    sha256sum --quiet --check logs/sources.sha256
    bash verify.sh
    for report in sources.sha256 audit.log replay.log dependencies.tsv; do
      cmp "logs/$report" "verification/$report"
    done
    echo "Verified $project and matched the recorded proof reports."
  )
done
