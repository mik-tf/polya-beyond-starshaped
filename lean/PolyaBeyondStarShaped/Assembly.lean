import PolyaBeyondStarShaped.OrderedField

/-!
# Two-term reduction

If the counting function satisfies a two-term bound with a strictly
negative (Dirichlet) or strictly positive (Neumann) second term, namely
surplus `c` minus an error `e < c`, then the Weyl term is a strict bound.
The error budget lemma covers `e = K η(δ)` with `η(δ) ≤ ε` and `K ε < c`.
-/

namespace PolyaBeyondStarShaped

section Assembly

variable {R : Type} [OrderedField R]

/-- Error budget: `η ≤ ε`, `K ≥ 0`, `K ε < c` give `K η < c`. -/
theorem error_budget {K eta eps c : R} (hK : (0 : R) ≤ K) (he : eta ≤ eps)
    (hc : K * eps < c) : K * eta < c :=
  lt_of_le_of_lt (mul_le_mul_of_nonneg_left he hK) hc

/-- Strict gap: `e < c`, `B > 0` give `T - cB + eB < T`. -/
theorem dirichlet_gap {T c e B : R} (hec : e < c) (hB : (0 : R) < B) :
    T + (-(c * B) + e * B) < T := by
  have h1 : e * B < c * B := mul_lt_mul_of_pos_right hec hB
  have h2 := add_lt_add_left h1 (-(c * B))
  rw [OrderedField.add_left_neg] at h2
  have h3 := add_lt_add_left h2 T
  rw [add_zero] at h3
  exact h3

/-- Neumann analog: `e < c`, `B > 0` give `T < T + (cB - eB)`. -/
theorem neumann_gap {T c e B : R} (hec : e < c) (hB : (0 : R) < B) :
    T < T + (c * B - e * B) := by
  have h1 : (0 : R) < c * B - e * B := sub_pos_of_lt (mul_lt_mul_of_pos_right hec hB)
  have h2 := add_lt_add_left h1 T
  rw [add_zero] at h2
  exact h2

/-- Dirichlet Pólya from a two-term upper bound. -/
theorem dirichlet_polya {N T c e B : R} (hec : e < c) (hB : (0 : R) < B)
    (hN : N ≤ T + (-(c * B) + e * B)) : N < T :=
  lt_of_le_of_lt hN (dirichlet_gap hec hB)

/-- Neumann Pólya from a two-term lower bound. -/
theorem neumann_polya {N T c e B : R} (hec : e < c) (hB : (0 : R) < B)
    (hN : T + (c * B - e * B) ≤ N) : T < N :=
  lt_of_lt_of_le (neumann_gap hec hB) hN

end Assembly

end PolyaBeyondStarShaped
