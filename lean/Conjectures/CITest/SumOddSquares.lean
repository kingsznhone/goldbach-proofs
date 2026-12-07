import Mathlib
import Conjectures.CITest.SumOddSquares.StepLemma

theorem Conjectures.CITest.SumOddSquares :
    ∀ n : ℕ, (∑ k ∈ Finset.range n, (2 * k + 1)) = n ^ 2 := by
  intro n
  induction n with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ih]
    exact Conjectures.CITest.SumOddSquares.StepLemma m
