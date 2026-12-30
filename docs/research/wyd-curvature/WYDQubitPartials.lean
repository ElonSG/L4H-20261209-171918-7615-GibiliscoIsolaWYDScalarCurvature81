import Mathlib

open Set

namespace WYDQubitPartials

/-- Compare the accumulated loss and its numerator by the mean value theorem.
The pointwise comparison can use fixed coefficients evaluated at the right endpoint. -/
theorem cumulative_loss_bound {u limit rate : ℝ} {mass slack mass' slack' : ℝ → ℝ}
    (hu : 0 < u) (hm0 : mass 0 = 0) (hs0 : slack 0 = 0)
    (hm : ContinuousOn mass (Icc 0 u)) (hs : ContinuousOn slack (Icc 0 u))
    (hm' : ∀ s ∈ Ioo 0 u, HasDerivAt mass (mass' s) s)
    (hs' : ∀ s ∈ Ioo 0 u, HasDerivAt slack (slack' s) s)
    (hderiv : ∀ s ∈ Ioo 0 u, rate * slack' s < limit * mass' s) :
    rate * slack u < limit * mass u := by
  let f (s : ℝ) := limit * mass s - rate * slack s
  have hf : ContinuousOn f (Icc 0 u) :=
    (continuousOn_const.mul hm).sub (continuousOn_const.mul hs)
  have hf' (s : ℝ) (h : s ∈ Ioo 0 u) :
      HasDerivAt f (limit * mass' s - rate * slack' s) s :=
    ((hm' s h).const_mul limit).sub ((hs' s h).const_mul rate)
  obtain ⟨s, hsMem, hmean⟩ := exists_hasDerivAt_eq_slope f
    (fun s => limit * mass' s - rate * slack' s) hu hf hf'
  have hzero : f 0 = 0 := by simp [f, hm0, hs0]
  rw [hzero, sub_zero, sub_zero] at hmean
  have hpos : 0 < f u / u := by
    rw [← hmean]
    exact sub_pos.mpr (hderiv s hsMem)
  exact sub_pos.mp ((div_pos_iff_of_pos_right hu).mp hpos)

/-- Recover positivity of both one-root derivatives from the curvature deficit
and the upper bound on its derivative in the radius. -/
theorem both_partials_positive {deficit slope radius total : ℝ}
    (hd : 0 < deficit) (hs : 0 ≤ slope) (hr : 0 ≤ radius) (ht : 0 < total)
    (hdecay : (1 - radius) * slope < deficit) :
    0 < (deficit + (1 + radius) * slope) / total^2 ∧
      0 < (deficit - (1 - radius) * slope) / total^2 := by
  have hrad : 0 ≤ 1 + radius := by linarith
  exact ⟨div_pos (add_pos_of_pos_of_nonneg hd (mul_nonneg hrad hs)) (sq_pos_of_pos ht),
    div_pos (sub_pos.mpr hdecay) (sq_pos_of_pos ht)⟩

#print axioms cumulative_loss_bound
#print axioms both_partials_positive

end WYDQubitPartials
