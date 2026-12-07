import Mathlib
import Main

namespace Conjectures.CITest.GrhZetaNonvanishing

lemma not_trivial_zero_of_half_lt_re {s : ℂ} (hs : (1 / 2 : ℝ) < s.re) :
    ¬ ∃ n : ℕ, s = -2 * ((n : ℂ) + 1) := by
  rintro ⟨n, rfl⟩
  have hre : (-2 * ((n : ℂ) + 1)).re = -2 * ((n : ℝ) + 1) := by
    simp
  linarith

lemma riemannZeta_ne_zero_of_half_lt_re {s : ℂ} (hs : (1 / 2 : ℝ) < s.re) (h1 : s ≠ 1) :
    riemannZeta s ≠ 0 := by
  intro h0
  have htriv := not_trivial_zero_of_half_lt_re hs
  have hre : s.re = 1 / 2 := riemannHypothesis s h0 htriv h1
  linarith

end Conjectures.CITest.GrhZetaNonvanishing
