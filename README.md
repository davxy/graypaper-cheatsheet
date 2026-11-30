# JAM Gray Paper — Notation Cheat Sheet

A compact, printable index of the notation used in the
[JAM Gray Paper](https://github.com/gavofyork/graypaper), on two A4 pages:

- **Page 1 — Index of Notation**: state components, blackboard sets, protocol
  functions, host calls, utilities, constants and signing contexts —
  reorganized for quick recall rather than in the paper's order, with mnemonic
  letters underlined and an *"easily confused"* section for the symbol pairs
  that trip everyone up (ϕ vs φ, ρ vs ϱ, ξ vs Ξ, …).
- **Page 2 — Set Structures**: the tuple fields of each structured set
  (𝔸, ℙ, 𝕎, ℝ, 𝔻, 𝔾, 𝕌, 𝕐, ℂ, 𝕊, 𝕏, 𝕃, 𝕥, 𝕂, 𝕋, 𝕄, 𝕀), with the field letters
  used when destructuring and their types.

The Gray Paper requires no particular math skill to read — the real cost is
remembering a large vocabulary of single-letter symbols. This sheet is meant
to be printed and taped next to your monitor.

**Tracks Gray Paper draft: `0.8.1`**, the release tagged `v0.8.1` (2026-11-16,
`main` at `ab320d0`; see `\gpversion` and `\gprevision` in `cheatsheet.tex`).
Earlier builds are kept in `prev/`.

`graypaper/graypaper.pdf` is the official 0.8.1 release PDF (dark pages).
`graypaper/graypaper-white.pdf` is the same release source built with a white
page and black text.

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
