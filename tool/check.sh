#!/usr/bin/env bash
# The one definition of green, run by CI and by hand: `bash tool/check.sh`.
# `bash tool/check.sh no-flutter` runs only the dependency check.
#
# Locally the SDK is `fvm dart` (pinned in .fvmrc). CI installs that same
# version and has no fvm, so there it is the `dart` on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -n "${CI:-}" ]; then dart=(dart); else dart=(bash tool/hook.sh fvm dart); fi

# Not one path through the dependency graph may reach package:flutter.
# `tail -n +3` drops FVM's "Flutter SDK x.y.z" banner, which would otherwise
# make the grep pass for the wrong reason; plain dart prints no banner.
no_flutter() {
  local deps
  deps="$("${dart[@]}" pub deps --style=list)"
  [ -z "${CI:-}" ] && deps="$(tail -n +3 <<<"$deps")"
  if grep -qi flutter <<<"$deps"; then
    echo "check: a dependency path reaches package:flutter:" >&2
    grep -i flutter <<<"$deps" >&2
    return 1
  fi
}

if [ "${1:-}" = no-flutter ]; then no_flutter; exit; fi

"${dart[@]}" pub get
"${dart[@]}" format --output=none --set-exit-if-changed lib test example
"${dart[@]}" analyze --fatal-infos lib test example
no_flutter
"${dart[@]}" test
