import Mathlib

open scoped BigOperators

namespace WYDSector

/-- Spectral triple sum with the repeated-index diagonal removed. -/
noncomputable def curvatureSum {n : ℕ}
    (H : ℝ → ℝ → ℝ → ℝ) (spectrum : Fin n → ℝ) : ℝ :=
  (∑ i, ∑ j, ∑ k, H (spectrum i) (spectrum j) (spectrum k)) -
    ∑ i, H (spectrum i) (spectrum i) (spectrum i)

theorem curvatureSum_two
    (H : ℝ → ℝ → ℝ → ℝ)
    (swap12 : ∀ x y z, H x y z = H y x z)
    (swap23 : ∀ x y z, H x y z = H x z y) (x y : ℝ) :
    curvatureSum H ![x,y] = 3 * (H x x y + H x y y) := by
  simp only [curvatureSum, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,
    swap12, swap23]
  ring

theorem curvatureSum_three
    (H : ℝ → ℝ → ℝ → ℝ)
    (swap12 : ∀ x y z, H x y z = H y x z)
    (swap23 : ∀ x y z, H x y z = H x z y) (x y z : ℝ) :
    curvatureSum H ![x,y,z] =
      curvatureSum H ![x,y] + 3 * (H x x z + H y y z + 2 * H x y z +
        H x z z + H y z z) := by
  rw [curvatureSum_two H swap12 swap23]
  have third : (![x,y,z] : Fin 3 → ℝ) 2 = z := rfl
  simp only [curvatureSum, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    third, swap12, swap23]
  ring

/-- Adding a single distinguished eigenvalue leaves exactly the triples
with one or two occurrences of its index after subtracting the diagonal. -/
theorem curvatureSum_snoc {m : ℕ}
    (H : ℝ → ℝ → ℝ → ℝ)
    (swap12 : ∀ x y z, H x y z = H y x z)
    (swap23 : ∀ x y z, H x y z = H x z y)
    (u : Fin m → ℝ) (z : ℝ) :
    curvatureSum H (Fin.snoc u z) =
      curvatureSum H u + 3 * ((∑ i, ∑ j, H (u i) (u j) z) +
        ∑ i, H (u i) z z) := by
  unfold curvatureSum
  simp only [Fin.sum_univ_castSucc, Fin.snoc_castSucc, Fin.snoc_last]
  simp only [Finset.sum_add_distrib]
  have oneLast (i j : Fin m) : H z (u i) (u j) = H (u i) (u j) z :=
    (swap12 z (u i) (u j)).trans (swap23 (u i) z (u j))
  simp only [oneLast, swap23 _ z, swap12 z]
  ring

/-- The common leading contribution to the three cyclic orders of
two small arguments and one large argument cancels in the average. -/
theorem mixed_limit_cancellation {amplitude z kernel : ℝ}
    (hneA : amplitude ≠ 0) (hneZ : z ≠ 0) :
    let pair := amplitude / z
    let leadingFirst := (kernel / (pair * pair)) / ((-z) * (-z))
    let leadingSecond := kernel^2 / ((-z)^2 * pair * kernel * pair)
    (leadingFirst - leadingSecond/2 - leadingSecond/2) / 3 = 0 := by
  dsimp
  field_simp
  ring

theorem small_block_margins {m : ℝ} (hm : 2 ≤ m) :
    m^2/16 ≤ (m^2-1)/8-(3*m^2+1)/1000 ∧
    m^2/10 ≤ (29*m^2-36)/144-(9/1000)*(m^2+1) := by
  have hsq : 4 ≤ m^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hm) (show 0 ≤ m+2 by linarith)]
  constructor <;> nlinarith

theorem mixed_error_margins {m : ℝ} (hm : 2 ≤ m) :
    (24*m+3)/1000 < m^2/10 ∧
    (3*m^2+9*m+3)/1000 < m^2/16 := by
  have half : m ≤ m^2/2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hm) (show 0 ≤ m by linarith)]
  have hsq : 4 ≤ m^2 := by linarith
  constructor <;> linarith

/-- An error in the mixing derivative vanishes at equal eigenvalues.
A derivative bound controls the error in proportion to the spectral gap. -/
theorem small_pair_transfer {err : ℝ → ℝ} {x y base slope margin : ℝ}
    (hxy : x < y) (equalRoots : err x = 0)
    (continuous : ContinuousOn err (Set.Icc x y))
    (differentiable : DifferentiableOn ℝ err (Set.Ioo x y))
    (bound : ∀ z ∈ Set.Ioo x y, |deriv err z| ≤ margin)
    (baseLower : slope * (y - x) ≤ base) (marginSmall : margin < slope) :
    0 < base + err y := by
  obtain ⟨z, hz, hmean⟩ := exists_deriv_eq_slope err hxy continuous differentiable
  have gap : 0 < y - x := sub_pos.mpr hxy
  have signed : -margin ≤ deriv err z := (abs_le.mp (bound z hz)).1
  rw [equalRoots, sub_zero, eq_div_iff gap.ne'] at hmean
  have errLower : -margin * (y - x) ≤ err y := by
    rw [← hmean]
    exact mul_le_mul_of_nonneg_right signed gap.le
  have total : 0 < (slope - margin) * (y - x) :=
    mul_pos (sub_pos.mpr marginSmall) gap
  nlinarith only [total, baseLower, errLower]

/-- A small-to-large transfer has a positive leading derivative when the
two scaled error derivatives are smaller than its margin. -/
theorem small_large_transfer {t base errSmall errLarge margin : ℝ}
    (ht : 0 < t) (htOne : t ≤ 1) (marginNonneg : 0 ≤ margin)
    (baseLower : 2 * margin < base)
    (smallBound : |errSmall| ≤ margin) (largeBound : |errLarge| ≤ margin) :
    0 < (base + errSmall - t * errLarge) / t^2 := by
  have smallLower := (abs_le.mp smallBound).1
  have largeUpper := (abs_le.mp largeBound).2
  have scaleLarge : t * errLarge ≤ margin := calc
    t * errLarge ≤ t * margin := mul_le_mul_of_nonneg_left largeUpper ht.le
    _ ≤ margin := by simpa only [one_mul] using
      mul_le_mul_of_nonneg_right htOne marginNonneg
  apply div_pos _ (sq_pos_of_pos ht)
  linarith

#print axioms curvatureSum_two
#print axioms curvatureSum_three
#print axioms curvatureSum_snoc
#print axioms mixed_limit_cancellation
#print axioms small_block_margins
#print axioms mixed_error_margins
#print axioms small_pair_transfer
#print axioms small_large_transfer

end WYDSector
