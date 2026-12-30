import Mathlib

namespace WYDBoundaryModel

/-- Exact scaling of the WYD kernel when only one argument is large. -/
theorem mixed_kernel_scaled {a x z t : ℝ} (hx : 0 < x) (hz : 0 < z) (ht : 0 < t)
    (hcomp : t*x < z) (ha : a ≠ 0) (hb : 1-a ≠ 0) :
    (((z/t)^a-x^a)*((z/t)^(1-a)-x^(1-a))) /
        (a*(1-a)*(z/t-x)^2) =
      t*((1-(t*x/z)^a)*(1-(t*x/z)^(1-a)) /
        (a*(1-a)*z*(1-t*x/z)^2)) := by
  have Hu : 0 < z/t := div_pos hz ht
  have ex (e : ℝ) : x^e = (z/t)^e * (t*x/z)^e := by
    rw [← Real.mul_rpow Hu.le (by positivity), show (z/t)*(t*x/z) = x by field_simp]
  have prod : (z/t)^a*(z/t)^(1-a) = z/t := by
    rw [← Real.rpow_add Hu, show a+(1-a) = 1 by ring, Real.rpow_one]
  have horiz : z/t-x = (z/t)*(1-t*x/z) := by field_simp
  have htcomp : 1-t*x/z ≠ 0 := (sub_pos.mpr ((div_lt_one hz).mpr hcomp)).ne'
  have p (e : ℝ) : (z/t)^e-x^e = (z/t)^e*(1-(t*x/z)^e) := by
    rw [ex e]
    ring
  rw [p a, p (1-a), horiz]
  calc
    _ = ((z/t)^a*(z/t)^(1-a))*((1-(t*x/z)^a)*(1-(t*x/z)^(1-a))) /
        (a*(1-a)*((z/t)*(1-t*x/z))^2) := by ring
    _ = _ := by
      rw [prod]
      field_simp [ht.ne', hz.ne', ha, hb, htcomp]

/-- The leading two-small-root curvature model before normalizing the trace. -/
noncomputable def leadingPair (w x y : ℝ) : ℝ :=
  -w^2*(3/(2*(x+y))+(10/9)*(y-x)^2/(x+y)^3)

/-- Along the exact equidistribution direction the leading quadratic model
has a strictly positive derivative at unequal small eigenvalues. -/
theorem leadingPair_balance_gain {w x y : ℝ} (hw : w ≠ 0) (hx : 0 < x) (hxy : x < y) :
    0 < (40/9)*w^2*(y-x)/(x+y)^3 := by
  have hs : 0 < x+y := by linarith
  have hdiff : 0 < y-x := sub_pos.mpr hxy
  positivity

theorem leadingPair_balance_derivative {w x y : ℝ} :
    HasDerivAt (fun t : ℝ => leadingPair w (x+t) (y-t))
      ((40/9)*w^2*(y-x)/(x+y)^3) 0 := by
  have hline : HasDerivAt (fun t : ℝ => y-x-2*t) (-2) 0 := by
    simpa only [mul_one, zero_sub] using
      (hasDerivAt_const 0 (y-x)).fun_sub
        ((hasDerivAt_id' (0 : ℝ)).const_mul 2)
  have h := ((hline.pow 2).const_mul ((10/9 : ℝ)/(x+y)^3)).const_add
    (3/(2*(x+y)))
  have hfinal := h.const_mul (-w^2)
  convert hfinal using 1
  · ext t
    unfold leadingPair
    rw [show x+t+(y-t)=x+y by ring, show y-t-(x+t)=y-x-2*t by ring]
    simp only [Pi.pow_apply]
    ring
  · dsimp
    ring

/-- The inverse-diagonal midpoint defect driving the asymptotic obstruction. -/
theorem inverse_jensen_gap : (1/2 : ℝ)*(1/1+1/3)-1/2 = 1/6 := by norm_num

theorem positive_corrected_limit {w : ℝ} (hw : w ≠ 0) :
    0 < (w^2/216)*(1/6) := by positivity

#print axioms mixed_kernel_scaled
#print axioms leadingPair_balance_gain
#print axioms leadingPair_balance_derivative
#print axioms positive_corrected_limit

end WYDBoundaryModel
