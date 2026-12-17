import Mathlib

/-- The least excess over half the interval that forces the pairwise sums. -/
noncomputable def erdos866Threshold (k n : ℕ) : ℕ :=
  sInf {t : ℕ | ∀ A : Finset ℤ,
    A ⊆ Finset.Icc (1 : ℤ) (2 * (n : ℤ)) →
    n + t ≤ A.card →
    ∃ b : Fin k → ℤ, Function.Injective b ∧
      ∀ i j : Fin k, i < j → b i + b j ∈ A}

def wishpool_target_prop : Prop :=
  ∃ (c C : ℝ) (n₀ : ℕ), 0 < c ∧ 0 < C ∧ 1 ≤ n₀ ∧
    ∀ n : ℕ, n₀ ≤ n →
      c * Real.sqrt (n : ℝ) ≤ (erdos866Threshold 6 n : ℝ) ∧
      (erdos866Threshold 6 n : ℝ) ≤ C * Real.sqrt (n : ℝ)
