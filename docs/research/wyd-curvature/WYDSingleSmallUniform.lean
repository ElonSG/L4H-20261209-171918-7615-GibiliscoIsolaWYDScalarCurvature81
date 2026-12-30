import Mathlib

namespace WYDSingleSmallUniform

open scoped BigOperators

theorem deficit_radial_expansion (w A P C e V : ℝ) :
    3/2 - (1 - C*(w^2-(w+2*(A-P))^2) + 2/V - 2*C*(A+P+e)^2) =
      1/2 - 2/V + C*(4*w*(P-A)-4*(P-A)^2+2*(A+P+e)^2) := by
  ring

/-- The logarithmic normalization retains the terms linear and quadratic
in the small exponent and leaves a remainder carrying a fast factor. -/
theorem deficit_logarithmic_bracket (w A P e : ℝ) :
    (4*w*(P-A)-4*(P-A)^2+2*(A+P+e)^2)/4 =
      w*P-P^2/2 + (-w*A+3*A*P-A^2/2+(A+P)*e+e^2/2) := by
  ring

/-- A uniform gap for each power averaged in the parameter model. -/
theorem averaged_model_power_gap {β X y z U : ℝ}
    (hβ : 0 ≤ β) (hone : β ≤ 1)
    (hX : 0 < X) (hXU : X ≤ U)
    (hy : 0 < y) (hyz : y < z) (hzU : z ≤ U) :
    β*(β+1)*(U^3)⁻¹*(z-y) ≤
      β*X^(β-1)*(y^(-β-1)-z^(-β-1)) := by
  have hU : 0 < U := hX.trans_le hXU
  have hd (x : ℝ) (hx : 0 < x) :
      HasDerivAt (fun v : ℝ => v^(-β-1)) ((-β-1)*x^(-β-2)) x := by
    simpa only [show -β-1-1 = -β-2 by ring] using
      (Real.hasDerivAt_rpow_const (p := -β-1) (Or.inl hx.ne'))
  have hc : ContinuousOn (fun v : ℝ => v^(-β-1)) (Set.Icc y z) := by
    intro x hx
    exact (hd x (hy.trans_le hx.1)).continuousAt.continuousWithinAt
  obtain ⟨v,hv,hm⟩ := exists_hasDerivAt_eq_slope
    (fun u : ℝ => u^(-β-1)) (fun u => (-β-1)*u^(-β-2))
    hyz hc (fun x hx => hd x (hy.trans hx.1))
  have hslope : y^(-β-1)-z^(-β-1) = (β+1)*v^(-β-2)*(z-y) := by
    have h := (eq_div_iff (sub_ne_zero.mpr hyz.ne')).mp hm
    linarith only [h]
  have hxpow := Real.rpow_le_rpow_of_nonpos hX hXU (sub_nonpos.mpr hone)
  have hvpow := Real.rpow_le_rpow_of_nonpos (hy.trans hv.1) (hv.2.le.trans hzU)
    (show -β-2 ≤ 0 by linarith)
  have hpow : (U^3)⁻¹ ≤ X^(β-1)*v^(-β-2) := by
    calc
      (U^3)⁻¹ = U^(β-1)*U^(-β-2) := by
        rw [← Real.rpow_add hU, show β-1+(-β-2) = -(3 : ℝ) by ring,
          Real.rpow_neg hU.le]
        norm_num
      _ ≤ _ := mul_le_mul hxpow hvpow (Real.rpow_nonneg hU.le _) (Real.rpow_nonneg hX.le _)
  rw [hslope]
  calc
    _ = (U^3)⁻¹*(β*(β+1)*(z-y)) := by ring
    _ ≤ (X^(β-1)*v^(-β-2))*(β*(β+1)*(z-y)) :=
      mul_le_mul_of_nonneg_right hpow
        (mul_nonneg (mul_nonneg hβ (by linarith)) (sub_nonneg.mpr hyz.le))
    _ = _ := by ring

/-- A sample from the exact qubit deficit at exponents 2/3 and 1/3,
where the low-to-high eigenvalue ratio is 1/8. -/
theorem deficit_sample :
    (1 : ℚ)/2 - 2/(3/4) + (81/32)*
      (4*(1/3)*(1/3-2/9)-4*(1/3-2/9)^2+2*(2/9+1/3+1/9)^2) = 1/3 := by
  norm_num

#print axioms deficit_radial_expansion
#print axioms deficit_logarithmic_bracket
#print axioms averaged_model_power_gap
#print axioms deficit_sample

end WYDSingleSmallUniform
