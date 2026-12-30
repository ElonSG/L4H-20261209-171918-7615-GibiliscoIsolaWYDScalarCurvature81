import Mathlib

open scoped BigOperators

namespace WYDCenter

/-- The normalized Taylor coefficients of `((1+t)^a - 1)/(a*t)`,
with the continuous interpretation at `a=0`. -/
noncomputable def dividedPowerCoeff (a : ℝ) (j : ℕ) : ℝ :=
  (∏ i ∈ Finset.range j, (a - (i + 1 : ℕ))) / ((j+1).factorial : ℝ)

noncomputable def reciprocalJet (a : ℝ) (j : ℕ) : ℝ :=
  ∑ i ∈ Finset.range (j+1), dividedPowerCoeff a i * dividedPowerCoeff (1-a) (j-i)

theorem reciprocal_coefficients (a : ℝ) :
    let k := a*(1-a)
    reciprocalJet a 1 = -1/2 ∧
    reciprocalJet a 2 = 1/3-k/12 ∧
    reciprocalJet a 3 = -1/4+k/8 ∧
    reciprocalJet a 4 = 1/5-13*k/90+k^2/360 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;>
    norm_num [reciprocalJet, dividedPowerCoeff, Finset.sum_range_succ, Finset.prod_range_succ] <;>
    ring

private noncomputable def f₂ (k : ℝ) : ℝ := (k-1)/12
private noncomputable def f₃ (k : ℝ) : ℝ := (1-k)/24
private noncomputable def f₄ (k : ℝ) : ℝ := (3*k^2+19*k-19)/720

theorem inverse_jet (a : ℝ) :
    let k := a*(1-a)
    let c := reciprocalJet a
    c 1 + 1/2 = 0 ∧
    c 2 + c 1*(1/2) + f₂ k = 0 ∧
    c 3 + c 2*(1/2) + c 1*f₂ k + f₃ k = 0 ∧
    c 4 + c 3*(1/2) + c 2*f₂ k + c 1*f₃ k + f₄ k = 0 := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := reciprocal_coefficients a
  dsimp
  rw [h₁,h₂,h₃,h₄]
  refine ⟨?_,?_,?_,?_⟩
  · norm_num
  · simp only [f₂]
    ring
  · simp only [f₂, f₃]
    ring
  · simp only [f₂, f₃, f₄]
    ring

private noncomputable def q₁ (k : ℝ) : ℝ := (2*k-5)/12
private noncomputable def q₂ (k : ℝ) : ℝ := (3-2*k)/8
private noncomputable def q₃ (k : ℝ) : ℝ := (2*k^2+216*k-251)/720

/-- The logarithmic derivative coefficients follow by multiplying by `f`. -/
theorem log_derivative_jet (k : ℝ) :
    q₁ k + (1/2)*(1/2) = 2*f₂ k ∧
    q₂ k + (1/2)*q₁ k + f₂ k*(1/2) = 3*f₃ k ∧
    q₃ k + (1/2)*q₂ k + f₂ k*q₁ k + f₃ k*(1/2) = 4*f₄ k := by
  refine ⟨?_,?_,?_⟩ <;> simp only [q₁, q₂, q₃, f₂, f₃, f₄] <;> ring

private noncomputable def ℓ₁ (k : ℝ) : ℝ := q₁ k + 1/2
private noncomputable def ℓ₂ (k : ℝ) : ℝ := q₂ k + q₁ k
private noncomputable def ℓ₃ (k : ℝ) : ℝ := q₃ k + q₂ k

/-- Quadratic coefficient of the slice `h(1+t,1,1)`. -/
noncomputable def firstAxis (k : ℝ) : ℝ :=
  3*ℓ₃ k - ((f₂ k)^2+f₃ k)/2 + ℓ₂ k/2

/-- Quadratic coefficient of the slice `h(1,1,1+t)`. -/
noncomputable def thirdAxis (k : ℝ) : ℝ :=
  2*f₄ k+f₃ k+(f₂ k)^2 - ((ℓ₁ k)^2-ℓ₂ k)/2 + 2*ℓ₂ k +
    2*(3*q₃ k+4*q₂ k+q₁ k) - ((q₁ k)^2+q₂ k+q₁ k)

noncomputable def diagonalValue (k : ℝ) : ℝ := 3*ℓ₁ k-1/8-1/4

theorem first_axis_value (k : ℝ) :
    firstAxis k = (7*k^2+196*k+49)/1440 := by
  unfold firstAxis ℓ₃ ℓ₂ q₃ q₂ q₁ f₂ f₃
  ring

theorem third_axis_value (k : ℝ) :
    thirdAxis k = (-14*k^2+188*k-243)/1440 := by
  unfold thirdAxis ℓ₁ ℓ₂ q₃ q₂ q₁ f₂ f₃ f₄
  ring

theorem centered_coefficient (a n : ℝ) :
    let k := a*(1-a)
    n^2*(2*firstAxis k+thirdAxis k)-diagonalValue k =
      -(2*a-1)^2*(29*n^2-36)/288 := by
  dsimp
  rw [first_axis_value, third_axis_value]
  unfold diagonalValue ℓ₁ q₁
  ring

private noncomputable def quadraticPart (A B C E x y z : ℝ) : ℝ :=
  A*x^2 + A*y^2 + B*z^2 + C*x*y + E*x*z + E*y*z

/-- Every mixed quadratic term cancels after summing over three independent
indices of a centered spectrum. -/
theorem centered_triple_sum {ι : Type*} [Fintype ι] (v : ι → ℝ)
    (zeroSum : ∑ i, v i = 0) (A B C E : ℝ) :
    (∑ i, ∑ j, ∑ k, quadraticPart A B C E (v i) (v j) (v k)) =
      (Fintype.card ι : ℝ)^2*(2*A+B)*(∑ i, (v i)^2) := by
  simp only [quadraticPart, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, ← Finset.mul_sum, zeroSum, mul_zero, add_zero]
  ring

theorem uniform_hessian_margin {n : ℝ} (hn : 2 ≤ n) :
    -(29*n^2-36)/144 + (9/1000)*(n^2+1) < 0 := by
  have hn₂ : 4 ≤ n^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hn) (show 0 ≤ n+2 by linarith)]
  nlinarith

theorem three_variable_hessian_error {a b c : ℝ} :
    (|a|+|b|+|c|)^2 ≤ 3*(a^2+b^2+c^2) := by
  have h : (|a|+|b|+|c|)^2 ≤ 3*(|a|^2+|b|^2+|c|^2) := by
    nlinarith only [sq_nonneg (|a|-|b|), sq_nonneg (|a|-|c|), sq_nonneg (|b|-|c|)]
  simpa only [sq_abs] using h

/-- The largest monotone metric's independent expansion in Dittmann (55). -/
theorem rld_coefficient_crosscheck (n : ℝ) :
    n^2*(2*firstAxis (-2)+thirdAxis (-2))-diagonalValue (-2) =
      -(5/2)*(n^2/16)+n*(n/4)+(9/8-n^2) := by
  rw [first_axis_value, third_axis_value]
  unfold diagonalValue ℓ₁ q₁
  ring

#print axioms inverse_jet
#print axioms log_derivative_jet
#print axioms centered_coefficient
#print axioms centered_triple_sum
#print axioms uniform_hessian_margin
#print axioms three_variable_hessian_error
#print axioms rld_coefficient_crosscheck

end WYDCenter
