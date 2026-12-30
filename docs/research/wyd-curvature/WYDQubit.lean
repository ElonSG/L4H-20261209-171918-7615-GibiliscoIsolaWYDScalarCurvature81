import Mathlib

namespace WYDQubit

open Real

/-- The change of radial variable `r = tanh u`, `θ = arcsin r` yields this
algebraic expression for four times the radial second derivative of the warp,
after division by the warp and by `cosh u ^ 2`. -/
theorem radial_identity {a b x y t : ℝ} (hab : a+b=1) :
    2*(a^2-x^2+b^2-y^2-(1-t^2)) + (x+y-t)^2 + 2*t*(x+y-t) =
      -(1-t^2)+(a-b)^2-(x-y)^2 := by
  have heq : (a+b)^2=1 := by rw [hab]; norm_num
  nlinarith only [heq]

/-- If the ratio variable is below `tanh u`, the radial curvature factor
increases whenever its derivative has the stated Riccati bound. -/
theorem radial_factor_derivative_positive {g t gp : ℝ}
    (hg : 0 < g) (hgt : g < t) (hg₁ : g < 1) (hd : gp < 1-g^2) :
    0 < t*(1-g^2)-g*gp := by
  have hpos : 0 < 1-g^2 := by nlinarith [mul_pos (sub_pos.mpr hg₁) (show 0 < 1+g by linarith)]
  have h₁ := mul_lt_mul_of_pos_left hd hg
  have h₂ := mul_lt_mul_of_pos_right hgt hpos
  linarith

/-- The cross-multiplication in the differential comparison to `tanh`. -/
theorem riccati_lt {g u gp : ℝ} (hg : 0 < g) (hu : g < u)
    (hd : gp=1-g*u) : gp < 1-g^2 := by
  have hs := mul_lt_mul_of_pos_left hu hg
  nlinarith only [hs, hd]

/-- Difference identity used for the right side of the Riccati relation. -/
theorem ratio_derivative {a b x y : ℝ} (ha : a ≠ b) (hab : a+b=1) :
    ((a^2-x^2)-(b^2-y^2))/(a-b) = 1-((x-y)/(a-b))*(x+y) := by
  field_simp [sub_ne_zero.mpr ha]
  nlinarith [show (a-b)*(a+b) = a-b by rw [hab, mul_one]]

/-- The derivative of `z * coth z` lies strictly between zero and one for
positive `z`. The three hypotheses are `sinh z > z`, `cosh z > sinh z`,
and `sinh z * exp (-z) < z`, all used on the positive half-line. -/
private theorem derivative_scaled_coth_bounds {s c z : ℝ}
    (hs : 0 < s) (hc : 1 ≤ c) (hzs : z < s) (hz : s*(c-s)<z) :
    0 < (s*c-z)/s^2 ∧ (s*c-z)/s^2 < 1 := by
  have h2 : 0 < s^2 := by positivity
  constructor
  · apply div_pos _ h2
    nlinarith [mul_le_mul_of_nonneg_left hc hs.le]
  · apply (div_lt_iff₀ h2).mpr
    nlinarith

theorem scaled_coth_derivative_bounds {z : ℝ} (hz : 0 < z) :
    0 < (sinh z * cosh z - z) / (sinh z)^2 ∧
    (sinh z * cosh z - z) / (sinh z)^2 < 1 := by
  apply derivative_scaled_coth_bounds (sinh_pos_iff.mpr hz) (one_le_cosh z)
    (self_lt_sinh_iff.mpr hz)
  rw [cosh_sub_sinh]
  have hExp := add_one_lt_exp (show -2*z ≠ 0 by linarith)
  have hProduct : sinh z * exp (-z) = (1-exp (-2*z))/2 := by
    rw [Real.sinh_eq]
    calc
      _ = (exp z * exp (-z) - exp (-z) * exp (-z))/2 := by ring
      _ = _ := by
        rw [← exp_add, ← exp_add]
        rw [show z + -z = 0 by ring, show -z + -z = -2*z by ring, exp_zero]
  rw [hProduct]
  linarith

theorem scaled_coth_derivative_formula {z : ℝ} (hz : 0 < z) :
    HasDerivAt (fun x : ℝ => x*cosh x/sinh x)
      ((sinh z*cosh z-z)/(sinh z)^2) z := by
  have hS : sinh z ≠ 0 := (sinh_pos_iff.mpr hz).ne'
  have h : z * ((cosh z)^2 - (sinh z)^2) = z := by
    rw [cosh_sq_sub_sinh_sq, mul_one]
  have numerator :
      (1*cosh z+z*sinh z)*sinh z-z*cosh z*cosh z = sinh z*cosh z-z := by
    nlinarith only [h]
  rw [← numerator]
  exact ((hasDerivAt_id z).fun_mul (hasDerivAt_cosh z)).fun_div (hasDerivAt_sinh z) hS

#print axioms radial_identity
#print axioms radial_factor_derivative_positive
#print axioms riccati_lt
#print axioms ratio_derivative
#print axioms scaled_coth_derivative_bounds
#print axioms scaled_coth_derivative_formula

end WYDQubit
