import Target
import Mathlib.Tactic

/-!
The coloring of Landman and Robertson: multiples of nine get one color, the other numbers are
colored by parity.
-/

/-- Multiples of nine, then even numbers, then odd numbers. -/
def nineColor (n : ℕ) : Fin 3 :=
  if n % 9 = 0 then 2 else if n % 2 = 0 then 0 else 1

/-- Two numbers of one color with a prime difference are not multiples of nine and differ by two. -/
theorem nineColor_step {m n : ℕ} (hmn : m < n) (hp : Nat.Prime (n - m))
    (hc : nineColor m = nineColor n) : n = m + 2 ∧ m % 9 ≠ 0 ∧ n % 9 ≠ 0 := by
  have key : (m % 9 = 0 ∧ n % 9 = 0) ∨ (m % 9 ≠ 0 ∧ n % 9 ≠ 0 ∧ m % 2 = n % 2) := by
    unfold nineColor at hc
    split_ifs at hc with h1 h2 h3 h4 h5 h6 h7 <;> omega
  rcases key with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
  · have h9 : 3 ∣ n - m := by omega
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp h9
    omega
  · have h2' : 2 ∣ n - m := by omega
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp h2'
    exact ⟨by omega, h1, h2⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro h
  obtain ⟨x, a, h1, h2⟩ := h nineColor 9 (by norm_num)
  have step : ∀ i, i + 1 < 9 → x (i + 1) = x i + 2 ∧ x i % 9 ≠ 0 ∧ x (i + 1) % 9 ≠ 0 := by
    intro i hi
    exact nineColor_step (h2 i hi).1 (h2 i hi).2
      ((h1 i (by omega)).2.trans (h1 (i + 1) hi).2.symm)
  have s0 := step 0 (by norm_num)
  have s1 := step 1 (by norm_num)
  have s2 := step 2 (by norm_num)
  have s3 := step 3 (by norm_num)
  have s4 := step 4 (by norm_num)
  have s5 := step 5 (by norm_num)
  have s6 := step 6 (by norm_num)
  have s7 := step 7 (by norm_num)
  norm_num at s0 s1 s2 s3 s4 s5 s6 s7
  omega
