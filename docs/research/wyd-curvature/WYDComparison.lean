import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic

open Set

namespace WYDComparison

/-- When two functions vanish at the left endpoint and the quotient of
their derivatives strictly decreases, the quotient of the functions
strictly decreases on the positive interval. -/
theorem strictAntiOn_quotient {R : ℝ} {num den weight radial : ℝ → ℝ}
    (hnum : ContinuousOn num (Ico 0 R)) (hden : ContinuousOn den (Ico 0 R))
    (hnum0 : num 0 = 0) (hden0 : den 0 = 0)
    (hnum' : ∀ x ∈ Ioo 0 R, HasDerivAt num (radial x * weight x) x)
    (hden' : ∀ x ∈ Ioo 0 R, HasDerivAt den (weight x) x)
    (hweight : ∀ x ∈ Ioo 0 R, 0 < weight x)
    (hpos : ∀ x ∈ Ioo 0 R, 0 < den x)
    (hradial : StrictAntiOn radial (Ioo 0 R)) :
    StrictAntiOn (fun x => num x / den x) (Ioo 0 R) := by
  apply strictAntiOn_of_deriv_neg (convex_Ioo 0 R)
  · exact (hnum.mono Ioo_subset_Ico_self).div (hden.mono Ioo_subset_Ico_self)
      (fun x hx => (hpos x hx).ne')
  · intro x hx
    rw [interior_Ioo] at hx
    have hsub : Icc 0 x ⊆ Ico 0 R := fun y hy => ⟨hy.1, hy.2.trans_lt hx.2⟩
    have hopen : Ioo 0 x ⊆ Ioo 0 R := fun y hy => ⟨hy.1, hy.2.trans hx.2⟩
    obtain ⟨c, hc, hmean⟩ := exists_ratio_hasDerivAt_eq_ratio_slope
      num (fun y => radial y * weight y) hx.1 (hnum.mono hsub)
      (fun y hy => hnum' y (hopen hy)) den weight (hden.mono hsub)
      (fun y hy => hden' y (hopen hy))
    rw [hnum0, hden0, sub_zero, sub_zero, ← mul_assoc] at hmean
    have hvalue := mul_right_cancel₀ (hweight c (hopen hc)).ne' hmean
    have hlt := hradial (hopen hc) hx hc.2
    have hgap : radial x * den x < num x := by
      calc
        radial x * den x < radial c * den x := mul_lt_mul_of_pos_right hlt (hpos x hx)
        _ = num x := by simpa [mul_comm] using hvalue
    change deriv (num / den) x < 0
    rw [((hnum' x hx).div (hden' x hx) (hpos x hx).ne').deriv]
    apply div_neg_of_neg_of_pos _ (sq_pos_of_pos (hpos x hx))
    calc
      radial x * weight x * den x - num x * weight x =
          (radial x * den x - num x) * weight x := by ring
      _ < 0 := mul_neg_of_neg_of_pos (sub_neg.mpr hgap) (hweight x hx)

/-- The tangential curvature of a spherical warp is strictly decreasing
where the positive warp is increasing and radial curvature strictly decreases.
The endpoint data represent the smooth center of the spherical metric. -/
theorem tangential_curvature_strictAntiOn {R : ℝ} {warp slope radial : ℝ → ℝ}
    (hwarp : ContinuousOn warp (Ico 0 R)) (hslope : ContinuousOn slope (Ico 0 R))
    (hwarp0 : warp 0 = 0) (hslope0 : slope 0 = 1)
    (hwarp' : ∀ x ∈ Ioo 0 R, HasDerivAt warp (slope x) x)
    (hslope' : ∀ x ∈ Ioo 0 R, HasDerivAt slope (-radial x * warp x) x)
    (hwarpPos : ∀ x ∈ Ioo 0 R, 0 < warp x)
    (hslopePos : ∀ x ∈ Ioo 0 R, 0 < slope x)
    (hradial : StrictAntiOn radial (Ioo 0 R)) :
    StrictAntiOn (fun x => (1 - slope x ^ 2) / warp x ^ 2) (Ioo 0 R) := by
  refine strictAntiOn_quotient (weight := fun x => 2 * warp x * slope x)
    (continuousOn_const.sub (hslope.pow 2)) (hwarp.pow 2) ?_ ?_ ?_ ?_ ?_ ?_ hradial
  · simp [hslope0]
  · simp [hwarp0]
  · intro x hx
    convert (hasDerivAt_const x (1 : ℝ)).sub ((hslope' x hx).pow 2) using 1
    ring
  · intro x hx
    convert (hwarp' x hx).pow 2 using 1
    ring
  · intro x hx
    exact mul_pos (mul_pos two_pos (hwarpPos x hx)) (hslopePos x hx)
  · exact fun x hx => sq_pos_of_pos (hwarpPos x hx)

#print axioms strictAntiOn_quotient
#print axioms tangential_curvature_strictAntiOn

end WYDComparison
