import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

/-- Lean's own decision about whether `0 < 1` in the natural numbers. -/
def natLtDecision : Decidable ((0 : ℕ) < 1) := inferInstance

/-- Mathlib's decision about whether `0 < 1` in the real numbers. -/
noncomputable def realLtDecision : Decidable ((0 : ℝ) < 1) := inferInstance

#print axioms natLtDecision

#print axioms realLtDecision

/-- On the natural numbers, `decide` runs the decision procedure. -/
theorem zero_lt_one_nat : (0 : ℕ) < 1 := by
  decide

/-- On the reals, `norm_num` builds a proof instead. -/
theorem zero_lt_one_real : (0 : ℝ) < 1 := by
  norm_num

#print axioms zero_lt_one_nat

#print axioms zero_lt_one_real
