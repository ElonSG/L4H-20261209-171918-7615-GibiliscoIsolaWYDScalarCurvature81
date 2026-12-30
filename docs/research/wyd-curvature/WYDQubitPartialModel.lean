import Mathlib

namespace WYDQubitPartialModel

open Set Real

private lemma cosine_hyperbolic_numerator_pos {v : ℝ} (hv : 0 < v) :
    0 < v*cosh v-sinh v := by
  have h0 : (fun u : ℝ => u*cosh u-sinh u) 0 = 0 := by simp
  have hd (u : ℝ) : HasDerivAt (fun v : ℝ => v*cosh v-sinh v) (u*sinh u) u := by
    convert ((hasDerivAt_id' u).fun_mul (hasDerivAt_cosh u)).fun_sub (hasDerivAt_sinh u) using 1
    ring
  have hmono : StrictMonoOn (fun u : ℝ => u*cosh u-sinh u) (Ici 0) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici 0)
    · exact fun u _ => (hd u).continuousAt.continuousWithinAt
    · intro u hu
      rw [interior_Ici, mem_Ioi] at hu
      rw [(hd u).deriv]
      exact mul_pos hu (sinh_pos_iff.mpr hu)
  simpa only [h0] using hmono (show (0 : ℝ) ∈ Ici 0 by simp) hv.le hv

/-- The divided hyperbolic sine is strictly increasing in its positive scale. -/
theorem sinh_div_scale_strictMono {u : ℝ} (hu : 0 < u) :
    StrictMonoOn (fun s : ℝ => sinh (s*u)/s) (Ioi 0) := by
  have hd (s : ℝ) (hs : 0 < s) : HasDerivAt (fun r : ℝ => sinh (r*u)/r)
      ((s*u*cosh (s*u)-sinh (s*u))/s^2) s := by
    have harg := (hasDerivAt_id' s).mul_const u
    have hn := (hasDerivAt_sinh (s*u)).comp s harg
    have h := hn.fun_div (hasDerivAt_id' s) hs.ne'
    convert h using 1
    · rfl
    · simp only [Function.comp_apply, mul_one, one_mul]
      ring
  apply strictMonoOn_of_deriv_pos (convex_Ioi 0)
  · exact fun s hs => (hd s hs).continuousAt.continuousWithinAt
  · intro s hs
    rw [interior_Ioi] at hs
    rw [(hd s hs).deriv]
    exact div_pos (cosine_hyperbolic_numerator_pos (mul_pos hs hu)) (sq_pos_of_pos hs)

/-- At positive exponents the derivative of the difference of scaled
hyperbolic cotangents is positive. -/
theorem positive_coth_derivative_difference {a b u : ℝ}
    (hb : 0 < b) (hba : b < a) (hu : 0 < u) :
      0 < (b/sinh (b*u))^2-(a/sinh (a*u))^2 := by
  have ha := hb.trans hba
  have has : 0 < sinh (a*u) := sinh_pos_iff.mpr (mul_pos ha hu)
  have hbs : 0 < sinh (b*u) := sinh_pos_iff.mpr (mul_pos hb hu)
  have h := sinh_div_scale_strictMono hu hb ha hba
  have hlt : a/sinh (a*u) < b/sinh (b*u) := by
    change sinh (b*u)/b < sinh (a*u)/a at h
    have hcross := (div_lt_div_iff₀ hb ha).mp h
    exact (div_lt_div_iff₀ has hbs).mpr (by simpa only [mul_comm] using hcross)
  exact sub_pos.mpr (pow_lt_pow_left₀ hlt (div_nonneg ha.le has.le) (by decide))

/-- A positive derivative test for the weighted-deficit comparison in the
qubit partial derivatives. -/
theorem positive_weighted_deficit {u q R : ℝ} {M N : ℝ → ℝ}
    (hu : 0 < u) (hM0 : M 0 = 0) (hN0 : N 0 = 0)
    (hMc : ContinuousOn M (Icc 0 u)) (hNc : ContinuousOn N (Icc 0 u))
    (hM : ∀ s ∈ Ioo 0 u, DifferentiableAt ℝ M s)
    (hN : ∀ s ∈ Ioo 0 u, DifferentiableAt ℝ N s)
    (hder : ∀ s ∈ Ioo 0 u, q*deriv N s < R*deriv M s) :
    q*N u < R*M u := by
  have hfun : StrictMonoOn (fun s => R*M s-q*N s) (Icc 0 u) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc 0 u)
    · exact (continuousOn_const.mul hMc).sub (continuousOn_const.mul hNc)
    · intro s hs
      rw [interior_Icc] at hs
      have hD := (((hM s hs).hasDerivAt.const_mul R).fun_sub
        ((hN s hs).hasDerivAt.const_mul q)).deriv
      rw [hD]
      exact sub_pos.mpr (hder s hs)
  have h := hfun ⟨le_rfl, hu.le⟩ ⟨hu.le, le_rfl⟩ hu
  simp only [hM0, hN0, mul_zero, sub_zero] at h
  exact sub_pos.mp h

#print axioms sinh_div_scale_strictMono
#print axioms positive_coth_derivative_difference
#print axioms positive_weighted_deficit

end WYDQubitPartialModel
