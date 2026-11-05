# JAM Gray Paper — Notation Cheat Sheet

A compact, printable index of the notation used in the
[JAM Gray Paper](https://github.com/gavofyork/graypaper), on two A4 pages:

- **Page 1 — Index of Notation**: state components, blackboard sets, protocol
  functions, host calls, utilities, constants and signing contexts —
  reorganized for quick recall rather than in the paper's order, with mnemonic
  letters underlined and an *"easily confused"* section for the symbol pairs
  that trip everyone up (ϕ vs φ, ρ vs ϱ, ξ vs Ξ, …).
- **Page 2 — Set Structures**: the tuple fields of each structured set
  (𝔸, ℙ, 𝕎, ℝ, 𝔻, 𝔾, 𝕌, 𝕐, ℂ, 𝕊, 𝕃, 𝕏, 𝕂, 𝕋, 𝕄, 𝕀), with the field letters
  used when destructuring and their types.

The Gray Paper requires no particular math skill to read — the real cost is
remembering a large vocabulary of single-letter symbols. This sheet is meant
to be printed and taped next to your monitor.

**Tracks Gray Paper draft: `0.8.0Δ`**, i.e. the unreleased `main` branch at
commit `3861aed` (2026-10-30), 16 PRs after the 0.8.0 release (see
`\gpversion` and `\gprevision` in `cheatsheet.tex`). Earlier builds are kept
in `prev/`.

## Building

With a local TeX Live installation:

```sh
just tex          # or: xelatex cheatsheet.tex
```

Without one, via Docker (uses the `texlive/texlive` image, same as the
Gray Paper itself):

```sh
just docker
```

The sheet is plain LaTeX (`extarticle` + `mathabx` + `mathbbol`) and compiles
with either `xelatex` or `pdflatex`.

## Updating for a new Gray Paper draft

The content is derived from two files in the Gray Paper sources:

- `text/definitions.tex` — the "Index of Notation" appendix (the meanings);
- `preamble.tex` — the symbol macros (which glyph each name renders to).

When a new draft lands, diff those two files against the previous draft,
apply the changes here, and bump `\gpversion`. Symbols do get renamed and
reassigned between drafts — that's half the reason this sheet exists.

## Contributing

Corrections and improvements welcome, especially:

- mnemonics that actually help recall;
- new entries for the "easily confused" section;
- updates when a new Gray Paper draft changes notation.
