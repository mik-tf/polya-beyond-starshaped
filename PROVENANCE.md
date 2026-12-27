# Provenance of the paper on Pólya's conjecture beyond star-shaped domains

## Timeline

| Date | Step | Commit |
|---|---|---|
| 2026-12-21 | Pass 2: compactness lemmas closed, paper drafted, Lean 4 modules added | `00daf998` |
| 2026-12-22 | Pass 3: hostile referee fixes, Lean build audit, companion introduction drafted | `f4b845ee` |
| 2026-12-22 | Pass 4: audit of proofs and citations | `ac37cb5d` |
| 2026-12-22 | Release preparation: front matter, closing sections, figure, literature search, PDFs | the commit that adds this file |
| 2026-12-26 | Version 1.1: self-contained unconditional spectral transfer (U1+U2) and Filonov-Safarov/Glutsyuk-Kudryashov prior-art credit | `v1.1-unconditional-u1-u2` |

## Authorship

The author of record is Michaël Perreault. Claude (Anthropic) and Gemini (Google) were used in
December 2026, under the author's direction, as stated in the paper's Use of AI section. No AI
system is an author. This file does not record a decision to publish: that decision is the author's.

## Records

- Audit reports and the literature search are kept in the private working repository.
- `figures/two_obstacles.py`: script that draws the figure.
- `lean/`: Lean 4 files for the algebraic core only.

## Bibliography note

The DOI link 10.3934/jmd.2012.6.287 was removed from reference [GK12] in both source files.
Crossref lists two affiliation strings of that record as extra authors, so the automated
bibliography check reported authors as omitted. Title, authors (A. Glutsyuk, Yu. Kudryashov),
volume 6, pages 287 to 326 and year 2012 were compared with the Crossref record. No arXiv version
was found.
