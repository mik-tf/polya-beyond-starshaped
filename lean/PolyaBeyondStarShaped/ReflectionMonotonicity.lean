import PolyaBeyondStarShaped.OrderedField

/-!
# Reflection monotonicity of the escape function W

Algebraic core of the monotonicity lemma: at a reflection W jumps from
`-a` to `+a` with `a ≥ 0`; along shell segments W increases by at least a
fixed amount per step. A discrete orbit whose W values stay in `[-B, B]`
therefore has at most `2B / b` shell steps.
-/

namespace PolyaBeyondStarShaped

section Reflection

variable {R : Type} [OrderedField R]

/-- The reflection jump `-a ↦ a` never decreases W. -/
theorem reflection_jump_nonneg {a : R} (ha : (0 : R) ≤ a) : -a ≤ a := by
  have h1 : -a ≤ -(0 : R) := neg_le_neg ha
  rw [neg_zero] at h1
  exact OrderedField.le_trans h1 ha

/-- The size of the jump is `2a ≥ 0`. -/
theorem reflection_jump_increment {a : R} (ha : (0 : R) ≤ a) : (0 : R) ≤ a - (-a) :=
  sub_nonneg_of_le (reflection_jump_nonneg ha)

/-- Monotonicity of W along a discrete orbit with non-negative steps. -/
theorem monotone_of_steps (w : Nat → R) (h : ∀ k, w k ≤ w (k + 1)) :
    ∀ n, w 0 ≤ w n
  | 0 => OrderedField.le_refl _
  | n + 1 => OrderedField.le_trans (monotone_of_steps w h n) (h n)

/-- Linear growth of W when every step gains at least `b`. -/
theorem linear_growth (w : Nat → R) (b : R) (h : ∀ k, w k + b ≤ w (k + 1)) :
    ∀ n, w 0 + ofNatF n * b ≤ w n
  | 0 => by
      rw [ofNatF_zero, zero_mul, add_zero]
      exact OrderedField.le_refl _
  | n + 1 => by
      have ih := linear_growth w b h n
      rw [ofNatF_succ, right_distrib, OrderedField.one_mul, ← OrderedField.add_assoc]
      exact OrderedField.le_trans (add_le_add_right ih b) (h n)

/-- A bounded orbit has a bounded number of shell steps: `n b ≤ 2B`. -/
theorem steps_bounded (w : Nat → R) (b B : R) (h : ∀ k, w k + b ≤ w (k + 1))
    (n : Nat) (h0 : -B ≤ w 0) (hn : w n ≤ B) : ofNatF n * b ≤ B + B := by
  have h1 : w 0 + ofNatF n * b ≤ B := OrderedField.le_trans (linear_growth w b h n) hn
  have h2 := sub_le_sub h1 h0
  rw [OrderedField.add_comm (w 0) (ofNatF n * b), add_sub_cancel, sub_eq_add_neg, neg_neg] at h2
  exact h2

end Reflection

end PolyaBeyondStarShaped
