import Mathlib

-- CITest pending statement: sum of first n odd natural numbers equals n^2.
theorem Conjectures.CITest.SumOddSquares :
    ∀ n : ℕ, (∑ k ∈ Finset.range n, (2 * k + 1)) = n ^ 2 := by
  sorry
