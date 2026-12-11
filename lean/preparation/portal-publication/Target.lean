import Mathlib

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k → k ≠ 4 →
    let missingOffsets : ℕ → Set ℕ := fun j =>
      {s : ℕ | 0 < s ∧
        ¬ (∃ f : Fin j → ℕ,
          (∀ i : Fin j, 0 < f i) ∧
          j + s = Finset.sum Finset.univ (fun i : Fin j => f i ^ k))}
    ∃ g : ℕ, 2 ≤ g ∧
      (missingOffsets g).Finite ∧
      (∀ j : ℕ, g ≤ j → missingOffsets j = missingOffsets g) ∧
      (∀ j : ℕ, 0 < j → j < g → missingOffsets j ≠ missingOffsets g) ∧
      ∃! s : ℕ, s ∈ missingOffsets (g - 1) ∧ s ∉ missingOffsets g
