import Target

def gk103 (s x : ℕ) : Prop :=
  (s = 0 ∧ (x % 5 = 0 ∨ x % 5 = 1 ∨ x % 5 = 4)) ∨
    (s = 1 ∧ (x % 5 = 0 ∨ x % 5 = 2 ∨ x % 5 = 3))

instance (s x : ℕ) : Decidable (gk103 s x) := by
  unfold gk103; infer_instance

theorem gk103_mod (s x : ℕ) : gk103 s (x % 5) ↔ gk103 s x := by
  simp [gk103]

theorem gk103_step : ∀ b, b < 5 → ∀ c, c < 2 → ∀ r, r < 5 → ∀ s, s < 2 →
    gk103 s r → gk103 ((s + b) % 2) ((Nat.choose ((2 * b + c) % 5) b * r) % 5) := by
  decide

theorem gk103_key (m : ℕ) : ∀ c, c ≤ 1 → gk103 (m % 2) (Nat.choose (2 * m + c) m) := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro c hc
    rcases Nat.eq_zero_or_pos m with h0 | hm
    · subst h0
      interval_cases c <;> decide
    · have : Fact (Nat.Prime 5) := ⟨by norm_num⟩
      have hL : Nat.choose (2 * m + c) m ≡
          Nat.choose ((2 * m + c) % 5) (m % 5) * Nat.choose ((2 * m + c) / 5) (m / 5) [MOD 5] :=
        Choose.choose_modEq_choose_mod_mul_choose_div_nat
      have h1 : (2 * m + c) % 5 = (2 * (m % 5) + c) % 5 := by omega
      have h2 : (2 * m + c) / 5 = 2 * (m / 5) + (2 * (m % 5) + c) / 5 := by omega
      rw [h1, h2] at hL
      have hc' : (2 * (m % 5) + c) / 5 ≤ 1 := by omega
      have hq : m / 5 < m := Nat.div_lt_self hm (by norm_num)
      have IH := ih (m / 5) hq ((2 * (m % 5) + c) / 5) hc'
      rw [← gk103_mod] at IH
      have hstep := gk103_step (m % 5) (Nat.mod_lt _ (by norm_num)) c (by omega)
        (Nat.choose (2 * (m / 5) + (2 * (m % 5) + c) / 5) (m / 5) % 5)
        (Nat.mod_lt _ (by norm_num)) ((m / 5) % 2) (Nat.mod_lt _ (by norm_num)) IH
      have hpar : ((m / 5) % 2 + m % 5) % 2 = m % 2 := by omega
      have hL' : (2 * m + c).choose m % 5 = _ % 5 := hL
      rw [hpar, Nat.mul_mod_mod, ← hL'] at hstep
      exact (gk103_mod _ _).mp hstep

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨n, hn⟩ := h 4 2 0 0 5 (by norm_num) (by norm_num) (by norm_num) (by decide) 2
    (by norm_num) 0
  simp only at hn
  obtain ⟨-, -, -, hc⟩ := hn
  have e1 : (4 * (n : ℤ) + 0).toNat = 2 * (2 * n) + 0 := by omega
  have e2 : (2 * (n : ℤ) + 0).toNat = 2 * n := by omega
  rw [e1, e2] at hc
  have hk := gk103_key (2 * n) 0 (by norm_num)
  rw [show 2 * n % 2 = 0 by omega] at hk
  unfold gk103 at hk
  omega
