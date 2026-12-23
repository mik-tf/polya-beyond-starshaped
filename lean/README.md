# Lean 4 modules: Pólya bounds beyond star-shaped domains

Zero-Mathlib Lean 4 (`leanprover/lean4:v4.36.0`) formalization of the
algebraic core of the paper. No `sorry`, no custom axioms.

| File | Content |
|---|---|
| `OrderedField.lean` | Minimal ordered field class, lemmas, exact rationals `Q` |
| `ReflectionMonotonicity.lean` | Jump `-a` to `a`, monotone and linear growth of W, bounded number of shell steps |
| `ConformalScaling.lean` | `-C2 + Lambda c1^2 = 1`, shell lower bound, `W' <= C2 + Lambda M^2` |
| `TierConstants.lean` | Surplus `c = 4 mu0 - 1` for all five tiers, ordering, positivity |
| `Assembly.lean` | Error budget and the Dirichlet and Neumann two-term reductions |
| `AxiomsCheck.lean` | `#print axioms` for the main statements |

Build: `lake build`. Status (Pass 3, 2026-12-22): builds successfully (16 jobs)
with the pinned toolchain, 0 `sorry`, 0 `admit`. Of the ten theorems in
`AxiomsCheck.lean`, three use no axiom and seven use only `propext`.

The analytic steps (collar compactness, hugging lemma, Weyl two-term
asymptotics) are proved in the paper and are not formalized here.
