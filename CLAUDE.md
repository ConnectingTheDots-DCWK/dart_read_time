# dart_read_time

How long a piece of text takes to read. A standalone package with its own
repository, its own hooks and its own release cadence — consumed by
ripple_effect as a submodule, and by anything else as an ordinary pub
dependency.

The public surface is described in [`README.md`](README.md), which is what
pub.dev shows and is not repeated here. This file and the module files beside
the code are the reasoning.

## The one rule

**Not one path through this package's dependency graph may reach
`package:flutter`.** The bar is higher than avoiding `dart:ui`:
`package:flutter/foundation.dart` pulls it in on its own through
`assertions.dart`, so `@immutable` from `foundation` is as disqualifying as
`TextPainter` is. `@immutable` comes from `package:meta`.

That is not tidiness. How fast a language is read is a fact about the language,
so this has to be usable by a browser, a CLI, a server and a Flutter app alike,
and by a campaign runtime that is itself forbidden Flutter. `bash tool/check.sh
no-flutter` checks it, and a pre-commit hook and CI run it.

## What is here

| | |
| --- | --- |
| `src/text/script_counts.dart` | Walks the runes and counts each script in its own unit. The load-bearing file. |
| `src/text/markdown_prose.dart` | Markdown with the markup taken out, so what is left is what is read. |
| `src/speeds/reading_speed.dart` | What one language's numbers are, and what they rest on. |
| `src/speeds/speed_table.dart` | The fifty-four entries, the per-script rates, and the tag reduction. |
| `src/estimate/read_time.dart` | Counts in, a `Duration` out. |

Reasoning per area: [`lib/src/text/CLAUDE.md`](lib/src/text/CLAUDE.md) (the
script decides the unit, and why Hangul is not a counted script),
[`lib/src/estimate/CLAUDE.md`](lib/src/estimate/CLAUDE.md) (detection is a
seam, not a dependency), [`lib/src/speeds/CLAUDE.md`](lib/src/speeds/CLAUDE.md)
(measured and derived are kept on the data).

## Working on it

`bash tool/check.sh` is green or it is not done: format, analyze, the
dependency check, tests. `fvm dart`, never `fvm flutter` and never a bare
`dart`.

The tests are the specification. Each one pins something that would otherwise
be assumed: the Japanese and Chinese character counts are hand-counted, the
multiplier test exists because scaling the speed rather than the duration is
easy to get backwards, and the Korean test exists because the bug it guards
against would look like a reasonable simplification.

## Releasing

Bump `version` in `pubspec.yaml`, turn `## Unreleased` into `## <version>` in
the CHANGELOG, merge, then run **Actions → publish** on the default branch. It
tags `v<version>`, cuts the GitHub release with that CHANGELOG section as its
notes, and publishes to pub.dev with GitHub's OIDC token. Pushing a `v*` tag,
or creating a release in the UI, only publishes. `.github/workflows/publish.yml`
says why it dispatches itself on the tag, and what pub.dev's admin page must
allow for that.
