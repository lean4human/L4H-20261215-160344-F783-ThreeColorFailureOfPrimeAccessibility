import Mathlib.Data.Nat.Prime.Basic

def wishpool_target_prop : Prop :=
  ¬ (∀ c : ℕ → Fin 3, ∀ k : ℕ, 2 ≤ k →
    ∃ (x : ℕ → ℕ) (a : Fin 3),
      (∀ i < k, 0 < x i ∧ c (x i) = a) ∧
      ∀ i : ℕ, i + 1 < k →
        x i < x (i + 1) ∧ Nat.Prime (x (i + 1) - x i))
