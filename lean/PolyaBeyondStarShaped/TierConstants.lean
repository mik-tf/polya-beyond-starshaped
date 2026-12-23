import PolyaBeyondStarShaped.OrderedField

/-!
# Tier constants with exact rationals

Surplus `c = 4 μ₀ - 1` for the five tiers
`μ₀ = 1/3, 119/400, 17/50, 3/8, 2/5`, giving
`c = 1/3, 19/100, 9/25, 1/2, 3/5`, and the ordering
`19/100 < 1/3 < 9/25 < 1/2 < 3/5`. Every identity is reduced to a
natural-number cross-multiplication checked by `decide`.
-/

namespace PolyaBeyondStarShaped

section Tiers

variable {R : Type} [OrderedField R]

/-- Generic surplus identity `4 (p/q) = r/s + 1`. -/
theorem tier_surplus {p q r s : Nat} (hq : 0 < q) (hs : 0 < s)
    (h : 4 * p * s = (r + s) * q) :
    (ofNatF 4 / ofNatF 1 : R) * (ofNatF p / ofNatF q)
      = ofNatF r / ofNatF s + ofNatF 1 / ofNatF 1 := by
  rw [ofNatF_div_mul (by decide : 0 < 1) hq, ofNatF_div_add hs (by decide : 0 < 1)]
  apply ofNatF_div_eq (Nat.mul_pos (by decide) hq) (Nat.mul_pos hs (by decide))
  simp only [Nat.mul_one, Nat.one_mul]
  exact h

theorem tier_a_surplus : (ofNatF 4 / ofNatF 1 : R) * (ofNatF 1 / ofNatF 3)
    = ofNatF 1 / ofNatF 3 + ofNatF 1 / ofNatF 1 :=
  tier_surplus (by decide) (by decide) (by decide)

theorem tier_b_surplus : (ofNatF 4 / ofNatF 1 : R) * (ofNatF 119 / ofNatF 400)
    = ofNatF 19 / ofNatF 100 + ofNatF 1 / ofNatF 1 :=
  tier_surplus (by decide) (by decide) (by decide)

theorem tier_c_surplus : (ofNatF 4 / ofNatF 1 : R) * (ofNatF 17 / ofNatF 50)
    = ofNatF 9 / ofNatF 25 + ofNatF 1 / ofNatF 1 :=
  tier_surplus (by decide) (by decide) (by decide)

theorem tier_d_surplus : (ofNatF 4 / ofNatF 1 : R) * (ofNatF 3 / ofNatF 8)
    = ofNatF 1 / ofNatF 2 + ofNatF 1 / ofNatF 1 :=
  tier_surplus (by decide) (by decide) (by decide)

theorem tier_e_surplus : (ofNatF 4 / ofNatF 1 : R) * (ofNatF 2 / ofNatF 5)
    = ofNatF 3 / ofNatF 5 + ofNatF 1 / ofNatF 1 :=
  tier_surplus (by decide) (by decide) (by decide)

/-- Every tier has `μ₀ > 1/4`, so the surplus is positive. -/
theorem tier_mu_gt_quarter :
    (ofNatF 1 / ofNatF 4 : R) < ofNatF 1 / ofNatF 3 ∧
    (ofNatF 1 / ofNatF 4 : R) < ofNatF 119 / ofNatF 400 ∧
    (ofNatF 1 / ofNatF 4 : R) < ofNatF 17 / ofNatF 50 ∧
    (ofNatF 1 / ofNatF 4 : R) < ofNatF 3 / ofNatF 8 ∧
    (ofNatF 1 / ofNatF 4 : R) < ofNatF 2 / ofNatF 5 :=
  ⟨ofNatF_div_lt (by decide) (by decide) (by decide),
   ofNatF_div_lt (by decide) (by decide) (by decide),
   ofNatF_div_lt (by decide) (by decide) (by decide),
   ofNatF_div_lt (by decide) (by decide) (by decide),
   ofNatF_div_lt (by decide) (by decide) (by decide)⟩

/-- Tier ordering `19/100 < 1/3 < 9/25 < 1/2 < 3/5`. -/
theorem tier_ordering :
    (ofNatF 19 / ofNatF 100 : R) < ofNatF 1 / ofNatF 3 ∧
    (ofNatF 1 / ofNatF 3 : R) < ofNatF 9 / ofNatF 25 ∧
    (ofNatF 9 / ofNatF 25 : R) < ofNatF 1 / ofNatF 2 ∧
    (ofNatF 1 / ofNatF 2 : R) < ofNatF 3 / ofNatF 5 :=
  ⟨ofNatF_div_lt (by decide) (by decide) (by decide),
   ofNatF_div_lt (by decide) (by decide) (by decide),
   ofNatF_div_lt (by decide) (by decide) (by decide),
   ofNatF_div_lt (by decide) (by decide) (by decide)⟩

/-- Positivity of a surplus `r/s` with `r, s > 0`. -/
theorem surplus_pos {r s : Nat} (hr : 0 < r) (hs : 0 < s) :
    (0 : R) < ofNatF r / ofNatF s :=
  div_pos (ofNatF_pos hr) (ofNatF_pos hs)

end Tiers

end PolyaBeyondStarShaped
