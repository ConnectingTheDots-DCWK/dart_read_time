# Reading speeds

The per-language and per-script rates and the evidence behind each, in `lib/src/speeds/`. Root: `../../../CLAUDE.md`.

See also:
- `../text/CLAUDE.md`: why a language's own script and a quotation are priced apart

## Measured and derived are kept on the data

Seventeen entries come from cross-linguistic reading studies. Thirty-seven are
extrapolations, and `SpeedEvidence` plus `derivedFrom` say so on every one.

The distinction lives on the data rather than in a comment because it is the
kind that gets lost: a table that mixes the two silently invites its guesses to
be quoted back as findings. A caller can ask, and the app that consumes this
can show a reader which it got.

**No extrapolation rests on another.** Malay is reasoned from Spanish directly
rather than from Indonesian, even though Indonesian is the closer relative,
because a chain of extrapolations is a guess wearing a citation. The test
enforces it: every `derived` entry must name a `measured` one.

Three entries resist the neighbour rule and say so in their own `note`:

- **Vietnamese** spaces every *syllable*, so a whitespace split returns roughly
  twice the tokens another language would. Its words-per-minute is raised to
  match, which makes the duration right and the word count incomparable.
- **Thai** and **Khmer** are derived from *Chinese* — not by any relation, but
  by the only property that decides the unit: no spaces between words.
