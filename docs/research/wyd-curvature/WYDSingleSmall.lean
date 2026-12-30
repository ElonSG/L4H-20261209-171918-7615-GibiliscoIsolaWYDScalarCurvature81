import WYDSector

open scoped BigOperators

namespace WYDSingleSmall

/-- The sum over ordered index pairs consists of a diagonal and two equal
off-diagonal halves. Equal values at different indices still occur twice. -/
theorem sum_pair_partition {m : ℕ} (f : Fin m → Fin m → ℝ)
    (symmetric : ∀ i j, f i j = f j i) :
    (∑ i, ∑ j, f i j) =
      (∑ i, f i i) + 2 * (∑ i, ∑ j, if i < j then f i j else 0) := by
  have split (i j : Fin m) :
      f i j = (if i = j then f i j else 0) +
        (if i < j then f i j else 0) + (if j < i then f i j else 0) := by
    rcases lt_trichotomy i j with h | h | h
    · simp [h, h.ne, not_lt_of_ge h.le]
    · subst j
      simp
    · simp [h, h.ne.symm, not_lt_of_ge h.le]
  have fourth : (∑ i, ∑ j, if j < i then f i j else 0) =
      (∑ i, ∑ j, if i < j then f i j else 0) := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by
      rw [symmetric j i]
  calc
    (∑ i, ∑ j, f i j) =
        ∑ i, ∑ j, ((if i = j then f i j else 0) +
          (if i < j then f i j else 0) + (if j < i then f i j else 0)) :=
      Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => split i j
    _ = _ := by
      simp only [Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.mem_univ, ite_true, fourth]
      ring

/-- Separate the contribution of a distinguished index into its two-index
curvatures and triples with two distinct indices from the other block. -/
theorem curvatureSum_snoc_pairs {m : ℕ} (H : ℝ → ℝ → ℝ → ℝ)
    (swap12 : ∀ x y z, H x y z = H y x z)
    (swap23 : ∀ x y z, H x y z = H x z y)
    (u : Fin m → ℝ) (x : ℝ) :
    WYDSector.curvatureSum H (Fin.snoc u x) =
      WYDSector.curvatureSum H u +
        (∑ i, WYDSector.curvatureSum H ![u i, x]) +
        6 * (∑ i, ∑ j, if i < j then H (u i) (u j) x else 0) := by
  rw [WYDSector.curvatureSum_snoc H swap12 swap23,
    sum_pair_partition (fun i j => H (u i) (u j) x) (fun i j => swap12 (u i) (u j) x)]
  simp only [WYDSector.curvatureSum_two H swap12 swap23, Finset.sum_add_distrib,
    ← Finset.mul_sum]
  ring

/-- Positive high-coordinate gap in the logarithmic limit. -/
theorem logarithmic_transfer_gap {X y z U : ℝ}
    (hx : 0 < X) (hy : 0 < y) (hyz : y < z) (hX : X ≤ U) (hz : z ≤ U) :
    0 < (z-y)/U^3 ∧ (z-y)/U^3 ≤ (1/X)*(1/y-1/z) := by
  have hpz := hy.trans hyz
  have hU := hpz.trans_le hz
  have hd : 0 < z-y := sub_pos.mpr hyz
  have hxyz : 0 < X*y*z := mul_pos (mul_pos hx hy) hpz
  have hcap : X*y*z ≤ U^3 := by
    calc
      X*y*z ≤ (U*U)*U :=
        mul_le_mul (mul_le_mul hX (hyz.le.trans hz) hy.le hU.le) hz hpz.le
          (mul_nonneg hU.le hU.le)
      _ = U^3 := by ring
  refine ⟨div_pos hd (pow_pos hU 3), ?_⟩
  rw [show (1/X)*(1/y-1/z)=(z-y)/(X*y*z) by field_simp]
  exact div_le_div_of_nonneg_left hd.le hxyz hcap

#print axioms curvatureSum_snoc_pairs
#print axioms logarithmic_transfer_gap

end WYDSingleSmall
