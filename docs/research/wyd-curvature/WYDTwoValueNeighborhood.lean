import Mathlib

namespace WYDTwoValueNeighborhood

private noncomputable def profile (a r s : ℝ) (b c : ℝ → ℝ) (v : ℝ) : ℝ :=
  (r+s*v)*(a*(r^3-r)+a*(s^3-s)/v+r^2*s*b v+r*s^2*c v)

private noncomputable def margins (a v b c b' c' : ℝ) : ℝ × ℝ × ℝ × ℝ :=
  ((1+v)*(b'+c')+b+c, a+b', -a/v^2+v*c'+c, v*b'+b+c')

/-- Separate the four coefficients that control two-block equalization
for all multiplicities at least one. -/
theorem derivative_margin_decomposition {a r s v bv cv db dc : ℝ}
    {b c : ℝ → ℝ} (hv : v ≠ 0)
    (hb : HasDerivAt b db v) (hc : HasDerivAt c dc v)
    (hbv : b v = bv) (hcv : c v = cv) :
    let d := margins a v bv cv db dc
    deriv (profile a r s b c) v =
      r*s*(d.1+(r^2-1)*d.2.1+(s^2-1)*d.2.2.1+(r*s-1)*d.2.2.2) := by
  have hleft := (hasDerivAt_id' v).const_mul s |>.const_add r
  have hdiv := (hasDerivAt_const v (a*(s^3-s))).fun_div (hasDerivAt_id' v) hv
  have hright := ((hdiv.const_add (a*(r^3-r))).add (hb.const_mul (r^2*s))).add
    (hc.const_mul (r*s^2))
  have hprofile := (hleft.fun_mul hright).deriv
  unfold profile
  dsimp at hprofile
  rw [hprofile, hbv, hcv]
  dsimp [margins, id]
  field_simp
  ring

/-- The diagonal and first derivative values force all coefficient functions
to vanish at the same central ratio. -/
theorem margins_at_one (a : ℝ) :
    margins a 1 (3*a) (3*a) (-a) (-2*a) = (0, 0, 0, 0) := by
  simp [margins]
  ring_nf
  simp

/-- Positive coefficient functions suffice at arbitrary block sizes. -/
theorem positive_combination {r s d₀ d₁ d₂ d₃ : ℝ}
    (hr : 1 ≤ r) (hs : 1 ≤ s)
    (hd₀ : 0 < d₀) (hd₁ : 0 ≤ d₁) (hd₂ : 0 ≤ d₂) (hd₃ : 0 ≤ d₃) :
    0 < r*s*(d₀+(r^2-1)*d₁+(s^2-1)*d₂+(r*s-1)*d₃) := by
  have hr' : 0 < r := by linarith
  have hs' : 0 < s := by linarith
  have hrr : 0 ≤ r^2-1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hr) (by positivity : 0 ≤ r+1)]
  have hss : 0 ≤ s^2-1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hs) (by positivity : 0 ≤ s+1)]
  have hrs : 0 ≤ r*s-1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hs)]
  positivity

#print axioms derivative_margin_decomposition
#print axioms margins_at_one
#print axioms positive_combination

end WYDTwoValueNeighborhood
