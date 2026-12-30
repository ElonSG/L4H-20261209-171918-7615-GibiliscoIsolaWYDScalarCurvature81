import Mathlib

namespace WYDTwoValues

open Polynomial

/-- Multiplicities for the eight possible placements of two distinct spectral
values. The fully symmetric kernel has four distinct evaluations. -/
theorem two_value_multiplicities (r s : ℕ) (H : ℝ → ℝ → ℝ → ℝ)
    (x y : ℝ) (swap12 : ∀ a b c, H a b c = H b a c)
    (swap23 : ∀ a b c, H a b c = H a c b) :
    let value : Fin r ⊕ Fin s → ℝ := Sum.elim (fun _ => x) (fun _ => y)
    (∑ i, ∑ j, ∑ k, H (value i) (value j) (value k)) -
      (∑ i, H (value i) (value i) (value i)) =
      ((r : ℝ)^3-r)*H x x x + ((s : ℝ)^3-s)*H y y y +
        3*(r : ℝ)^2*s*H x x y + 3*(r : ℝ)*(s : ℝ)^2*H x y y := by
  simp only [Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, swap12, swap23]
  ring

private noncomputable def dPoly : Polynomial ℝ := (1 + X) * (1 + X + X^2)
private noncomputable def nPoly : Polynomial ℝ :=
  -18 - 27*X - 54*X^2 - 45*X^3 - 54*X^4 - 27*X^5 - 18*X^6

private noncomputable def aPoly : Polynomial ℝ := X^3 * dPoly^2
private noncomputable def bPoly : Polynomial ℝ := dPoly^2
private noncomputable def cPoly : Polynomial ℝ := X^2 * nPoly
private noncomputable def ePoly : Polynomial ℝ := X * nPoly

private noncomputable def numerator (r s : ℝ) : Polynomial ℝ :=
  (C r + C s * X^3) *
    (-9 * C (r^3-r) * aPoly - 9 * C (s^3-s) * bPoly +
      4 * C (r^2*s) * cPoly + 4 * C (r*s^2) * ePoly)

private noncomputable def base : Polynomial ℝ :=
  144*X+900*X^2+2844*X^3+6048*X^4+9684*X^5+12492*X^6+
    13536*X^7+12492*X^8+9684*X^9+6048*X^10+2844*X^11+900*X^12+144*X^13
private noncomputable def left : Polynomial ℝ :=
  72*X^2+504*X^3+1440*X^4+2880*X^5+4149*X^6+4923*X^7+
    4797*X^8+4068*X^9+2844*X^10+1620*X^11+675*X^12+189*X^13+27*X^14
private noncomputable def right : Polynomial ℝ :=
  27+189*X+675*X^2+1620*X^3+2844*X^4+4068*X^5+4797*X^6+
    4923*X^7+4149*X^8+2880*X^9+1440*X^10+504*X^11+72*X^12
private noncomputable def middle : Polynomial ℝ :=
  144*X+828*X^2+2340*X^3+4680*X^4+6948*X^5+8676*X^6+
    9144*X^7+8676*X^8+6948*X^9+4680*X^10+2340*X^11+828*X^12+144*X^13

private noncomputable def certificate (r s : ℝ) : Polynomial ℝ :=
  C (r^2-1) * C (r*s) * left +
    C (s^2-1) * C (r*s) * right +
    C (r*s-1) * C (r*s) * middle + C (r*s) * base

/-- Rational reduction of the two axial curvature slices at the exponents
one third and two thirds. The hypotheses avoid the off-diagonal quotients
at the center, where the simplified expression extends continuously. -/
theorem axial_reduction {x : ℝ} (hx : 0 < x) (hne : x ≠ 1) :
    let v := x^3
    let D := (1+x)*(1+x+x^2)
    let f := 2*(1+x+x^2)^2/(9*(1+x))
    let l := (-3-5*x-x^2)/(3*D)
    let q := (1+5*x+3*x^2)/(3*x^2*D)
    let ld := ((-5-2*x)*D-(-3-5*x-x^2)*(4*x+3*x^2+2))/(3*D^2)
    2*(3*(l+1/2)/(v-1)-((1-f)/(v-1))^2/2+l/2) +
        ((f^2-v)/(v-1)^2-l^2/2+2*x*ld/3-v*q^2) =
      nPoly.eval x/(162*x*D^2) := by
  have hD : (1+x)*(1+x+x^2) ≠ 0 := by positivity
  have hOne : 1+x ≠ 0 := by positivity
  have hu : x^3-1 ≠ 0 := by
    rw [show x^3-1 = (x-1)*(x^2+x+1) by ring]
    exact mul_ne_zero (sub_ne_zero.mpr hne) (by positivity)
  simp [nPoly]
  field_simp [hx.ne', hD, hOne, hu]
  ring

set_option maxRecDepth 3000 in
set_option maxHeartbeats 1000000 in
private theorem formal_derivative_polynomial (r s : ℝ) :
    X * dPoly * (numerator r s).derivative -
      (3*dPoly + 2*X*dPoly.derivative) * numerator r s =
        (1-X) * certificate r s := by
  apply Polynomial.funext
  intro x
  simp [numerator, aPoly, bPoly, cPoly, ePoly, dPoly, nPoly, certificate,
    base, left, right, middle, derivative_add, derivative_mul,
    derivative_pow, derivative_X, derivative_C]
  ring

private theorem cert_eval_pos {r s x : ℝ} (hr : 1 ≤ r) (hs : 1 ≤ s) (hx : 0 < x) :
    0 < (certificate r s).eval x := by
  have hr0 : 0 < r := by linarith
  have hs0 : 0 < s := by linarith
  have hr2 : 0 ≤ r^2-1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ r+1 by linarith)]
  have hs2 : 0 ≤ s^2-1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hs) (show 0 ≤ s+1 by linarith)]
  have hrs : 0 ≤ r*s-1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hs)]
  simp [certificate, base, left, right, middle]
  positivity

/-- Removing the trace-one additive constant, the scalar curvature computed
by the two-value expression with ratio of the second value to the first equal
to x³. -/
noncomputable def profileCurvature (r s x : ℝ) : ℝ :=
  (numerator r s).eval x / (648*x^3*(dPoly.eval x)^2)

theorem profile_from_multiplicities {r s x : ℝ} (hx : 0 < x) :
    profileCurvature r s x =
      (r+s*x^3)*(-(r^3-r)/72-(s^3-s)/(72*x^3) +
      r^2*s*nPoly.eval x/(162*x*(dPoly.eval x)^2) +
      r*s^2*nPoly.eval x/(162*x^2*(dPoly.eval x)^2)) := by
  have hdpos : 0 < dPoly.eval x := by
    simp [dPoly]
    positivity
  simp [profileCurvature, numerator, aPoly, bPoly, cPoly, ePoly]
  field_simp [hx.ne', hdpos.ne']
  ring

/-- The curvature of the two-value expression strictly increases as a ratio
below one moves towards one, and strictly decreases above one. -/
theorem profile_derivative_sign {r s x : ℝ}
    (hr : 1 ≤ r) (hs : 1 ≤ s) (hx : 0 < x) :
    (x < 1 → 0 < deriv (profileCurvature r s) x) ∧
      (1 < x → deriv (profileCurvature r s) x < 0) := by
  have dpos : 0 < dPoly.eval x := by
    simp only [dPoly, eval_mul, eval_add, eval_one, eval_X, eval_pow]
    positivity
  let den : ℝ → ℝ := fun t => 648*t^3*(dPoly.eval t)^2
  let den' := 648*(3*x^2*(dPoly.eval x)^2 + x^3*(2*dPoly.eval x*dPoly.derivative.eval x))
  have hden : HasDerivAt den den' x := by
    have hd := (dPoly.hasDerivAt x).pow 2
    have hx' := (hasDerivAt_id' x).pow 3
    convert (hx'.mul hd).const_mul (648:ℝ) using 1
    · funext y
      simp only [den, Pi.pow_apply, Pi.mul_apply]
      ring
    · dsimp [den']
      ring
  have hdenpos : 0 < den x := by dsimp [den]; positivity
  have hderiv : HasDerivAt (profileCurvature r s)
      (((numerator r s).derivative.eval x*den x-(numerator r s).eval x*den') / (den x)^2) x := by
    exact (Polynomial.hasDerivAt (numerator r s) x).fun_div hden hdenpos.ne'
  rw [hderiv.deriv]
  have identity := congrArg (Polynomial.eval x) (formal_derivative_polynomial r s)
  simp at identity
  have combine :
      (numerator r s).derivative.eval x * den x - (numerator r s).eval x * den' =
        (648*x^2*dPoly.eval x)*((1-x)*(certificate r s).eval x) := by
    dsimp [den, den']
    calc
      _ = (648*x^2*dPoly.eval x) *
          (x*dPoly.eval x*(numerator r s).derivative.eval x -
                (3*dPoly.eval x+2*x*dPoly.derivative.eval x)*(numerator r s).eval x) := by ring
      _ = _ := by rw [identity]
  rw [combine]
  have hfactor : 0 < 648*x^2*dPoly.eval x := by positivity
  have hc := cert_eval_pos hr hs hx
  constructor
  · intro h
    exact div_pos (mul_pos hfactor (mul_pos (sub_pos.mpr h) hc)) (sq_pos_of_pos hdenpos)
  · intro h
    exact div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hfactor (mul_neg_of_neg_of_pos (sub_neg.mpr h) hc))
      (sq_pos_of_pos hdenpos)

theorem profile_strict_equalization {r s : ℝ} (hr : 1 ≤ r) (hs : 1 ≤ s) :
    StrictMonoOn (profileCurvature r s) (Set.Ioc 0 1) ∧
      StrictAntiOn (profileCurvature r s) (Set.Ici 1) := by
  have hc : ContinuousOn (profileCurvature r s) (Set.Ioi 0) := by
    have hd (x : ℝ) (hx : x ∈ Set.Ioi 0) : 648*x^3*(dPoly.eval x)^2 ≠ 0 := by
      have hx0 : 0 < x := hx
      have hdpos : 0 < dPoly.eval x := by
        simp [dPoly]
        positivity
      positivity
    exact ((numerator r s).continuous.continuousOn).div
      (by fun_prop) hd
  constructor
  · apply strictMonoOn_of_deriv_pos (convex_Ioc 0 1) (hc.mono fun x hx => hx.1)
    intro x hx
    rw [interior_Ioc] at hx
    exact (profile_derivative_sign hr hs hx.1).1 hx.2
  · have hsubset : Set.Ici (1 : ℝ) ⊆ Set.Ioi 0 := fun _ hx =>
      Set.mem_Ioi.mpr (zero_lt_one.trans_le (Set.mem_Ici.mp hx))
    apply strictAntiOn_of_deriv_neg (convex_Ici 1) (hc.mono hsubset)
    intro x hx
    rw [interior_Ici] at hx
    have hx' : 1 < x := Set.mem_Ioi.mp hx
    exact (profile_derivative_sign hr hs (zero_lt_one.trans hx')).2 hx'

#print axioms two_value_multiplicities
#print axioms axial_reduction
#print axioms profile_from_multiplicities
#print axioms profile_derivative_sign
#print axioms profile_strict_equalization

end WYDTwoValues
