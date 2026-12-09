# Counting text

How text is cut into runs by script and counted, in `lib/src/text/`. Root: `../../../CLAUDE.md`.

See also:
- `../speeds/CLAUDE.md`: which rate prices each run, and why a quotation falls to a different one
- `../estimate/CLAUDE.md`: how caller-given language spans change rates, never units

## The script decides the unit, not the tag

The obvious design is to let the declared language pick words or characters for
the whole string. It is wrong twice over, and both cases are ordinary rather
than exotic: a Japanese passage quoting an English title is not all characters,
and an English passage quoting a Chinese name is not all words.

So the text is cut into runs by script and each run is priced in its own unit,
and the durations are **added**. What that buys beyond correctness is that the
tag stops being load-bearing: text in a language this table has never heard of
is still counted by the script it is actually written in, so a wrong or missing
tag costs a rate rather than an order of magnitude.

**Hangul is not a counted script**, and it is the one thing here most likely to
be "fixed" by somebody going on appearance. Korean spaces its eojeol. Moving it
in with Han and kana would overstate every Korean estimate, by up to about
double, and
`speed_table_test.dart` has a test named after it for exactly that reason.

`ReadingSpeed.nativeScripts` is what separates a language's own script from a
quotation in someone else's. Kanji inside Japanese prose is priced by the
Japanese entry; the same characters inside Thai prose are a quotation and fall
to what Han costs in general. Without that field a Han rate would leak into
every language that happened to carry one.
