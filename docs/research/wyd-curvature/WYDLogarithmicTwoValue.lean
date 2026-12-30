import Mathlib

namespace WYDLogarithmicTwoValue

structure ExponentialTerm where
  rate : ℕ
  constant : ℤ
  linear : ℤ
  quadratic : ℤ
  cubic : ℤ
  deriving Inhabited

def numerators : Fin 4 → List ExponentialTerm
  | 0 => [⟨5, 8, -12, 8, 0⟩, ⟨4, -8, 20, -24, 0⟩, ⟨3, -16, -8, 0, 16⟩,
      ⟨2, 16, -8, 0, 16⟩, ⟨1, 8, 20, 24, 0⟩, ⟨0, -8, -12, -8, 0⟩]
  | 1 => [⟨5, -16, 8, 0, 0⟩, ⟨4, 72, -24, 0, 0⟩, ⟨3, -120, 16, -8, 7⟩,
      ⟨2, 88, 8, 8, 3⟩, ⟨1, -24, -8, 0, -3⟩, ⟨0, 0, 0, 0, 1⟩]
  | 2 => [⟨5, 0, 0, 0, 1⟩, ⟨4, 24, -8, 0, -3⟩, ⟨3, -88, 8, -8, 3⟩,
      ⟨2, 120, 16, 8, 7⟩, ⟨1, -72, -24, 0, 0⟩, ⟨0, 16, 8, 0, 0⟩]
  | 3 => [⟨5, 24, -20, 8, 0⟩, ⟨4, -104, 52, -24, 0⟩, ⟨3, 192, -32, 16, 8⟩,
      ⟨2, -192, -32, -16, 8⟩, ⟨1, 104, 52, 24, 0⟩, ⟨0, -24, -20, -8, 0⟩]

/-- The coefficient multiplied by the factorial of the degree. -/
def ExponentialTerm.atDegree (entry : ExponentialTerm) (degree : ℕ) : ℤ :=
  let r : ℤ := entry.rate
  let k : ℤ := degree
  let k₂ : ℤ := (degree - 1 : ℕ)
  let k₃ : ℤ := (degree - 2 : ℕ)
  entry.constant * r^degree + entry.linear * k * r^(degree-1) +
    entry.quadratic * k * k₂ * r^(degree-2) + entry.cubic * k * k₂ * k₃ * r^(degree-3)

def coefficient (i : Fin 4) (degree : ℕ) : ℤ :=
  ((numerators i).map fun entry => entry.atDegree degree).sum

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem finite_positive (i : Fin 4) (degree : Fin 100) (h : 7 ≤ degree.val) :
    0 < coefficient i degree.val := by
  have verified : ∀ (j : Fin 4) (k : Fin 100), 7 ≤ k.val → 0 < coefficient j k.val := by
    decide
  exact verified i degree h

theorem finite_zero (i : Fin 4) (degree : Fin 7) : coefficient i degree.val = 0 := by
  have verified : ∀ (j : Fin 4) (k : Fin 7), coefficient j k.val = 0 := by decide
  exact verified i degree

theorem tail_dominance (n : ℕ) (hn : 100 ≤ n) :
    1000 * n^3 * 4^n < 8 * 5^n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  induction k with
  | zero => norm_num
  | succ k ih =>
    have hk : 100 ≤ 100 + k := Nat.le_add_right 100 k
    have hone : 100 * (100 + k + 1) ≤ 101 * (100 + k) := by omega
    have hpow := Nat.pow_le_pow_left hone 3
    rw [mul_pow, mul_pow] at hpow
    rw [← Nat.add_assoc, pow_succ, pow_succ]
    apply Nat.lt_of_mul_lt_mul_left (a := 100^3)
    calc
      _ = 1000 * (100^3 * (100 + k + 1)^3) * 4^(100+k) * 4 := by ring
      _ ≤ 1000 * (101^3 * (100 + k)^3) * 4^(100+k) * 4 := by gcongr
      _ = 101^3 * (1000 * (100+k)^3 * 4^(100+k)) * 4 := by ring
      _ < 101^3 * (8 * 5^(100+k)) * 4 := by
        exact Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_left (ih hk) (by decide)) (by decide)
      _ ≤ 100^3 * (8 * (5^(100+k) * 5)) := by
        rw [show 101^3 * (8 * 5^(100+k)) * 4 = (101^3 * 4) * (8 * 5^(100+k)) by ring]
        rw [show 100^3 * (8 * (5^(100+k) * 5)) = (100^3 * 5) * (8 * 5^(100+k)) by ring]
        exact Nat.mul_le_mul_right (8 * 5^(100+k)) (by decide)

#print axioms tail_dominance

private def ExponentialTerm.weight (entry : ExponentialTerm) : ℤ :=
  |entry.constant| + |entry.linear| + |entry.quadratic| + |entry.cubic|

set_option maxHeartbeats 800000 in
private theorem abs_term_bound (entry : ExponentialTerm) (n : ℕ)
    (hn : 100 ≤ n) (hr : entry.rate ≤ 4) :
    |entry.atDegree n| ≤ entry.weight * ((n : ℤ)^3 * 4^n) := by
  have hn' : (1 : ℤ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hn₁ : (↑(n-1) : ℤ) ≤ n := by exact_mod_cast Nat.sub_le n 1
  have hn₂ : (↑(n-2) : ℤ) ≤ n := by exact_mod_cast Nat.sub_le n 2
  have hr' : (entry.rate : ℤ) ≤ 4 := by exact_mod_cast hr
  have pow_bound (k : ℕ) (hk : k ≤ n) : (entry.rate : ℤ)^k ≤ 4 ^ n := by
    calc
      _ ≤ (4 : ℤ)^k := pow_le_pow_left₀ (by positivity) hr' _
      _ ≤ _ := pow_le_pow_right₀ (by decide) hk
  have h0 : (entry.rate : ℤ)^n ≤ (n : ℤ)^3 * 4^n := by
    calc
      _ ≤ (4 : ℤ)^n := pow_bound n le_rfl
      _ = 1 * 4^n := by ring
      _ ≤ _ := by gcongr; exact one_le_pow₀ hn'
  have h1 : (n : ℤ) * (entry.rate : ℤ)^(n-1) ≤ (n : ℤ)^3 * 4^n := by
    have h : (n : ℤ) ≤ (n : ℤ)^3 := by
      simpa only [pow_one] using pow_le_pow_right₀ hn' (by decide : 1 ≤ 3)
    exact mul_le_mul h (pow_bound _ (Nat.sub_le _ _)) (by positivity) (by positivity)
  have h2 : (n : ℤ) * (↑(n-1) : ℤ) * (entry.rate : ℤ)^(n-2) ≤ (n : ℤ)^3 * 4^n := by
    have h : (n : ℤ) * (↑(n-1) : ℤ) ≤ (n : ℤ)^3 := by
      calc
        _ ≤ (n : ℤ) * n := mul_le_mul_of_nonneg_left hn₁ (by positivity)
        _ = (n : ℤ)^2 := by ring
        _ ≤ _ := pow_le_pow_right₀ hn' (by decide)
    exact mul_le_mul h (pow_bound _ (Nat.sub_le _ _)) (by positivity) (by positivity)
  have h3 :
      (n : ℤ) * (↑(n-1) : ℤ) * (↑(n-2) : ℤ) * (entry.rate : ℤ)^(n-3) ≤ (n : ℤ)^3 * 4^n := by
    have h : (n : ℤ) * (↑(n-1) : ℤ) * (↑(n-2) : ℤ) ≤ (n : ℤ)^3 := by
      rw [pow_succ, pow_two]
      exact mul_le_mul (mul_le_mul_of_nonneg_left hn₁ (by positivity)) hn₂
        (by positivity) (by positivity)
    exact mul_le_mul h (pow_bound _ (Nat.sub_le _ _)) (by positivity) (by positivity)
  unfold ExponentialTerm.atDegree ExponentialTerm.weight
  dsimp
  refine le_trans (abs_add_le _ _) ?_
  refine le_trans (add_le_add_left (abs_add_le _ _) _) ?_
  refine le_trans (add_le_add_left (add_le_add_left (abs_add_le _ _) _) _) ?_
  simp only [abs_mul, abs_of_nonneg (show (0 : ℤ) ≤ n by positivity),
    abs_of_nonneg (show (0 : ℤ) ≤ (↑(n-1) : ℤ) by positivity),
    abs_of_nonneg (show (0 : ℤ) ≤ (↑(n-2) : ℤ) by positivity), abs_pow,
    abs_of_nonneg (show (0 : ℤ) ≤ entry.rate by positivity)]
  rw [add_mul, add_mul, add_mul]
  apply add_le_add
  · apply add_le_add
    · apply add_le_add
      · exact mul_le_mul_of_nonneg_left h0 (abs_nonneg _)
      · simpa only [mul_assoc] using mul_le_mul_of_nonneg_left h1 (abs_nonneg entry.linear)
    · simpa only [mul_assoc] using mul_le_mul_of_nonneg_left h2 (abs_nonneg entry.quadratic)
  · simpa only [mul_assoc] using mul_le_mul_of_nonneg_left h3 (abs_nonneg entry.cubic)

private theorem abs_list_bound (entries : List ExponentialTerm) (n : ℕ)
    (hn : 100 ≤ n) (hr : ∀ entry ∈ entries, entry.rate ≤ 4) :
    |(entries.map fun entry => entry.atDegree n).sum| ≤
      (entries.map ExponentialTerm.weight).sum * ((n : ℤ)^3 * 4^n) := by
  induction entries with
  | nil => simp
  | cons entry entries ih =>
    simp only [List.map_cons, List.sum_cons, add_mul]
    exact (abs_add_le _ _).trans (add_le_add
      (abs_term_bound entry n hn (hr entry (List.mem_cons_self ..)))
      (ih fun other h => hr other (List.mem_cons_of_mem _ h)))

private theorem leading (i : Fin 4) (n : ℕ) (hn : 100 ≤ n) :
    (8 : ℤ) * 5^n ≤ ((numerators i).head!).atDegree n := by
  have h₁ : (99 : ℤ) ≤ (↑(n-1) : ℤ) := by exact_mod_cast (by omega : 99 ≤ n-1)
  have h₂ : (98 : ℤ) ≤ (↑(n-2) : ℤ) := by exact_mod_cast (by omega : 98 ≤ n-2)
  have h₀ : (100 : ℤ) ≤ n := by exact_mod_cast hn
  have p1 : (5 : ℤ)^n = 5^(n-1)*5 := by
    rw [← pow_succ]
    congr 1
    omega
  have p2 : (5 : ℤ)^(n-1) = 5^(n-2)*5 := by
    rw [← pow_succ]
    congr 1
    omega
  have p3 : (5 : ℤ)^(n-2) = 5^(n-3)*5 := by
    rw [← pow_succ]
    congr 1
    omega
  fin_cases i <;> simp [numerators, ExponentialTerm.atDegree]
  · rw [p1, p2]
    have bound : (0 : ℤ) ≤ (n : ℤ) * ((8 : ℤ)*(↑(n-1) : ℤ)-60) :=
      mul_nonneg (by positivity) (by linarith)
    nlinarith only [mul_nonneg (show 0 ≤ (5 : ℤ)^(n-2) by positivity) bound]
  · rw [p1]
    have bound : (120 : ℤ) ≤ (n : ℤ) * 8 := by linarith
    nlinarith only [mul_nonneg (show 0 ≤ (5 : ℤ)^(n-1) by positivity) (sub_nonneg.mpr bound)]
  · rw [p1, p2, p3]
    have h01 : (100 * 99 : ℤ) ≤ (n : ℤ) * (↑(n-1) : ℤ) := by
      exact mul_le_mul h₀ h₁ (by decide) (by positivity)
    have bound : (1000 : ℤ) ≤ (n : ℤ) * (↑(n-1) : ℤ) * (↑(n-2) : ℤ) := by
      exact (by decide : (1000 : ℤ) ≤ (100*99)*98).trans
        (mul_le_mul h01 h₂ (by decide) (by positivity))
    nlinarith only [mul_nonneg (show 0 ≤ (5 : ℤ)^(n-3) by positivity) (sub_nonneg.mpr bound)]
  · rw [p1, p2]
    have bound : (0 : ℤ) ≤ (n : ℤ) * ((8 : ℤ)*(↑(n-1) : ℤ)-100) :=
      mul_nonneg (by positivity) (by linarith)
    nlinarith only [mul_nonneg (show 0 ≤ (5 : ℤ)^(n-2) by positivity) bound,
      show 0 ≤ (5 : ℤ)^(n-2) by positivity]

theorem every_positive_coefficient (i : Fin 4) (n : ℕ) (hn : 7 ≤ n) :
    0 < coefficient i n := by
  by_cases h : n < 100
  · exact finite_positive i ⟨n, h⟩ hn
  · have htail : 100 ≤ n := by omega
    have hr (entry : ExponentialTerm) (he : entry ∈ (numerators i).tail) : entry.rate ≤ 4 := by
      fin_cases i <;> simp [numerators] at he <;>
        rcases he with rfl | rfl | rfl | rfl | rfl <;> decide
    have hweight : ((numerators i).tail.map ExponentialTerm.weight).sum ≤ 1000 := by
      fin_cases i <;> decide
    have habs := abs_list_bound (numerators i).tail n htail hr
    have hdom : (1000 : ℤ) * (n : ℤ)^3 * 4^n < 8 * 5^n := by
      exact_mod_cast tail_dominance n htail
    have hbound := (habs.trans (mul_le_mul_of_nonneg_right hweight (by positivity))).trans_lt
      (by rwa [← mul_assoc])
    have hlead := leading i n htail
    have hsum : coefficient i n = ((numerators i).head!).atDegree n +
        ((numerators i).tail.map fun entry => entry.atDegree n).sum := by
      fin_cases i <;> rfl
    rw [hsum]
    have hneg := neg_abs_le ((numerators i).tail.map fun entry => entry.atDegree n).sum
    linarith

#print axioms every_positive_coefficient

#print axioms finite_zero
#print axioms finite_positive

end WYDLogarithmicTwoValue
