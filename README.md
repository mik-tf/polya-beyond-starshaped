# Asymptotic Dirichlet and Neumann Pólya Bounds Beyond Star-Shaped Domains via Conformal Exterior Metrics

(DOI: [10.5281/zenodo.25569903](https://doi.org/10.5281/zenodo.25569903))

An independent, self-contained conformal-exterior-metric proof of unconditional two-term Dirichlet and Neumann Pólya bounds at high frequency for smooth bounded domains that need not be star-shaped, without assuming Ivrii's periodic billiard hypothesis. Stronger unconditional asymptotic bounds ($c = 1/2$ in all $d \ge 2$ and $c = 3/5$ in $d = 2$) for all bounded smooth Euclidean domains were already proved by Filonov and Safarov (Funct. Anal. Appl. 44 (2010), 286-294, Theorem 1.4 and proof of Theorem 2.1 at (2.3), with Vorobets 1994) and Glutsyuk and Kudryashov (J. Mod. Dyn. 6 (2012), Theorem 2). Version 1.1 proves both the geometric non-trapping part and the full spectral transfer unconditionally and self-containedly in `paper.md`.

## Main Result

Let $\Omega \subset \mathbb{R}^d$, $d \ge 2$, be a smooth bounded domain whose closure is diffeomorphic to a closed ball, with no straight boundary segment, finite order of contact with lines and no forward-infinite hugging path. Write

$$W_d = \frac{\omega_d\,|\Omega|\,k^d}{(2\pi)^d}, \qquad B_d = \frac{\omega_{d-1}\,|\partial\Omega|\,k^{d-1}}{4(2\pi)^{d-1}}.$$

Then

$$N_D \le W_d - c\,B_d + o(k^{d-1}), \qquad N_N \ge W_d + c\,B_d + o(k^{d-1}),$$

with constants $c$ given tier by tier in the paper. The exact statements and hypotheses are in `paper.md`.

## Repository Contents

- `paper.md` / `polya-beyond-starshaped.pdf`: full research manuscript.
- `intro/intro.md` / `intro/intro.pdf`: plain-language companion introduction.
- `figures/`: figure of the paper and the script that draws it.
- `code/`: exact rational check of the constants and a floating point grid sanity check of the minorants (the latter is not a proof), with their outputs.
- `lean/`: zero-Mathlib Lean 4 (`v4.36.0`) files for the algebraic core only.
- `PROVENANCE.md`: provenance and use of AI.

## Verification

Requires Python 3 and Lean 4 `v4.36.0` (via `elan`).

```bash
python3 code/cert_constants.py
python3 code/crosscheck_minorants.py
cd lean && lake build
```

## License

- Research manuscripts and figures: CC BY 4.0 (`LICENSE-paper.md`).
- Verification scripts and Lean 4 code: MIT (`LICENSE`).

Version 1.1, 2026-12-26.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25569903.svg)](https://doi.org/10.5281/zenodo.25569903)
