import Mathlib.Analysis.Complex.Basic

/-!
Arithmetic on `ℝ` should not be unfolded by unification, even in files which (like this one) do not
use the module system: this used to make the `fun_prop` call below time out.
See https://github.com/leanprover-community/mathlib4/issues/46155.
-/

example {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → ℂ) (e : ι → ι → ℂ) (v : ℂ) :
    Continuous fun t ↦ ∑ p, ∑ q, e p q * (t - v) ^ 2 *
      (∏ r ∈ Finset.univ.erase p, (t - star (a r))) *
      (∏ r ∈ Finset.univ.erase q, (1 - a r * v)) := by
  fun_prop
