import Mathlib
import Conjectures.CITest.GrhZetaNonvanishing.HalfPlane

theorem Conjectures.CITest.GrhZetaNonvanishing :
    ∀ s : ℂ, (1 / 2 : ℝ) < s.re → s ≠ 1 → riemannZeta s ≠ 0 := by
  intro s hs h1
  exact Conjectures.CITest.GrhZetaNonvanishing.riemannZeta_ne_zero_of_half_lt_re hs h1
