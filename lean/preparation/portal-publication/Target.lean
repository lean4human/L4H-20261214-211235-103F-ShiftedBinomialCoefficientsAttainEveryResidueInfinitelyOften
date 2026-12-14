import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (a b α β : ℤ) (p : ℕ),
    0 < b → b < a → Nat.Prime p → ¬ ((p : ℤ) ∣ a) →
      ∀ r : ℕ, r < p →
        ∀ N : ℕ, ∃ n : ℕ,
          let upper := a * (n : ℤ) + α
          let lower := b * (n : ℤ) + β
          N < n ∧ 0 ≤ upper ∧ 0 ≤ lower ∧
            Nat.choose upper.toNat lower.toNat % p = r
