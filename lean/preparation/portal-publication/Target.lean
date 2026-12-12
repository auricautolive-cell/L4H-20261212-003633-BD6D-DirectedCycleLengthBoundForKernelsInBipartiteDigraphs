import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (q n : ℕ), 2 ≤ q → 0 < n →
    ∀ (arc : Fin n → Fin n → Prop),
      (∀ v, ¬ arc v v) →
      (∀ v, ∃ u, arc u v) →
      (∃ color : Fin n → Bool, ∀ u v, arc u v → color u ≠ color v) →
      let isCycleLength : ℕ → Prop := fun length =>
        2 ≤ length ∧
          ∃ cycle : Fin length → Fin n, Function.Injective cycle ∧
            ∀ i : Fin length,
              arc (cycle i)
                (cycle ⟨(i.val + 1) % length, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩)
      let ceilingQuotient : ℕ → ℕ := fun length => (length + q) / (q + 1)
      ∃ maxLength : ℕ, isCycleLength maxLength ∧
        (∀ length, isCycleLength length →
          ceilingQuotient length * maxLength ≤ ceilingQuotient maxLength * length) ∧
        ∃ Q : Finset (Fin n),
          (∀ u ∈ Q, ∀ v ∈ Q, ¬ arc u v) ∧
          (∀ v, ∃ u ∈ Q, ∃ k : ℕ, k ≤ q ∧
            ∃ path : Fin (k + 1) → Fin n,
              Function.Injective path ∧
              path ⟨0, Nat.succ_pos k⟩ = u ∧
              path (Fin.last k) = v ∧
              ∀ i : Fin k, arc (path i.castSucc) (path i.succ)) ∧
          Q.card * maxLength ≤ ceilingQuotient maxLength * n
