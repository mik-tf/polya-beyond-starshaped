import PolyaBeyondStarShaped.OrderedField

/-!
# Conformal scaling constant

With `Λ = (C₂ + 1) / c₁²` the conformal correction exactly compensates the
Hessian lower bound: `-C₂ + Λ c₁² = 1`, so `W' ≥ 1` on the shell whenever
`|∇u|² ≥ c₁²`. The upper bound `W' ≤ C₂ + Λ M²` is recorded as well.
-/

namespace PolyaBeyondStarShaped

section Conformal

variable {R : Type} [OrderedField R]

/-- Exact identity `-C₂ + ((C₂ + 1) / c₁²) c₁² = 1`. -/
theorem conformal_scaling {C2 c1 : R} (hc1 : (0 : R) < c1) :
    -C2 + ((C2 + 1) / (c1 * c1)) * (c1 * c1) = 1 := by
  have hne : c1 * c1 ≠ 0 := ne_zero_of_pos (mul_pos hc1 hc1)
  rw [div_mul_cancel (C2 + 1) (c1 * c1) hne, ← OrderedField.add_assoc,
      OrderedField.add_left_neg, OrderedField.zero_add]

/-- `Λ ≥ 0` when `C₂ ≥ 0` and `c₁ > 0`. -/
theorem lambda_nonneg {C2 c1 : R} (hC2 : (0 : R) ≤ C2) (hc1 : (0 : R) < c1) :
    (0 : R) ≤ (C2 + 1) / (c1 * c1) :=
  le_of_lt (div_pos (add_pos_of_nonneg_of_pos hC2 zero_lt_one) (mul_pos hc1 hc1))

/-- Shell lower bound: `|∇u|² ≥ c₁²` gives `-C₂ + Λ |∇u|² ≥ 1`. -/
theorem shell_lower_bound {C2 c1 g : R} (hC2 : (0 : R) ≤ C2) (hc1 : (0 : R) < c1)
    (hg : c1 * c1 ≤ g) : (1 : R) ≤ -C2 + ((C2 + 1) / (c1 * c1)) * g := by
  have hmul := mul_le_mul_of_nonneg_left hg (lambda_nonneg hC2 hc1)
  have hadd := OrderedField.add_le_add_left _ _ (-C2) hmul
  rw [conformal_scaling hc1] at hadd
  exact hadd

/-- Upper bound `W' ≤ C₂ + Λ M²` from `D²u ≤ C₂` and `|∇u|² ≤ M²`. -/
theorem w_derivative_upper {C2 L hess g M : R} (hL : (0 : R) ≤ L)
    (hh : hess ≤ C2) (hg : g ≤ M * M) : hess + L * g ≤ C2 + L * (M * M) :=
  add_le_add hh (mul_le_mul_of_nonneg_left hg hL)

/-- Lower bound `W' ≥ -C₂` off the shell (where the conformal term is `≥ 0`). -/
theorem w_derivative_lower {C2 hess t : R} (hh : -C2 ≤ hess) (ht : (0 : R) ≤ t) :
    -C2 ≤ hess + t := by
  have h := add_le_add hh ht
  rw [add_zero] at h
  exact h

end Conformal

end PolyaBeyondStarShaped
