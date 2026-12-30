import Target

namespace WYDTargetAudit

private theorem prefix_one :
    (Finset.univ : Finset (Fin 2)).filter (fun i => i.val < 1) = {0} := by decide

/-- The sorted qubit spectrum has its Bloch radius in the open unit ball. -/
theorem radius_range (x : Fin 2 → ℝ) (hx : gibiliscoIsola81DensitySpectrum x) :
    0 ≤ 2*x 0-1 ∧ 2*x 0-1 < 1 := by
  have hsort : x 1 ≤ x 0 := hx.1 (by decide : (0 : Fin 2) ≤ 1)
  have hsum : x 0 + x 1 = 1 := by simpa only [Fin.sum_univ_two] using hx.2.2
  constructor <;> linarith [hx.2.1 1]

/-- The frozen more-mixed relation for two qubits is ordered by increasing radius. -/
theorem more_mixed_iff_radius_le (x y : Fin 2 → ℝ) :
    gibiliscoIsola81MoreMixed x y ↔ 2*x 0-1 ≤ 2*y 0-1 := by
  constructor
  · intro h
    have head := h 1 (by decide)
    dsimp only at head
    rw [prefix_one, Finset.sum_singleton, Finset.sum_singleton] at head
    linarith
  · intro h k hk
    have cases : k = 0 ∨ k = 1 := by omega
    rcases cases with rfl | rfl
    · simp
    · dsimp only
      rw [prefix_one, Finset.sum_singleton, Finset.sum_singleton]
      linarith

/-- The removable mixed-power divided differences give the Fisher diagonal. -/
theorem kernel_diagonal {p x : ℝ} (hp : 1 < p) (hx : 0 < x) :
    gibiliscoIsola81Kernel p x x = 1/x := by
  let a : ℝ := 1/p
  have ha : 0 < a := by dsimp [a]; positivity
  have hb : 0 < 1-a := sub_pos.mpr ((div_lt_one (by linarith : 0 < p)).mpr hp)
  unfold gibiliscoIsola81Kernel gibiliscoIsola81DivDiff
  simp only [ite_true]
  change (deriv (fun t : ℝ => t^a) x * deriv (fun t : ℝ => t^(1-a)) x)/(a*(1-a)) = 1/x
  rw [(Real.hasDerivAt_rpow_const (p := a) (Or.inl hx.ne')).deriv,
      (Real.hasDerivAt_rpow_const (p := 1-a) (Or.inl hx.ne')).deriv]
  calc
    _ = x^(a-1)*x^(1-a-1) := by field_simp [ha.ne', hb.ne']
    _ = _ := by
      rw [← Real.rpow_add hx, show a-1+(1-a-1) = -1 by ring, Real.rpow_neg hx.le,
        Real.rpow_one, one_div]

#print axioms radius_range
#print axioms more_mixed_iff_radius_le
#print axioms kernel_diagonal

end WYDTargetAudit
