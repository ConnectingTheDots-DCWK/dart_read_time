#!/usr/bin/env bash
# The one definition of green, run by CI and by hand: `bash tool/check.sh`.
# `bash tool/check.sh no-flutter` runs only the dependency check.
#
# Locally the SDK is `fvm dart` (pinned in .fvmrc). CI installs that same
# version and has no fvm, so there it is the `dart` on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -n "${CI:-}" ]; then dart=(dart); else dart=(bash tool/hook.sh fvm dart); fi

# Not one path through the dependency graph may reach package:flutter. Only
# the `- package version` lines are searched: Flutter's Dart, under fvm and in
# CI alike, prints a "Flutter SDK x.y.z" banner first, which would otherwise
# make the check fail, or with `grep -v`, pass, for the wrong reason.
no_flutter() {
  local hits
  hits="$("${dart[@]}" pub deps --style=list | grep -iE '^[[:space:]]*- .*flutter' || true)"
  if [ -n "$hits" ]; then
    echo "check: a dependency path reaches package:flutter:" >&2
    echo "$hits" >&2
    return 1
  fi
}

if [ "${1:-}" = no-flutter ]; then no_flutter; exit; fi

"${dart[@]}" pub get
"${dart[@]}" format --output=none --set-exit-if-changed lib test example
"${dart[@]}" analyze --fatal-infos lib test example
no_flutter
"${dart[@]}" test
