import GameTheory.PressDyson.ZeroDeterminant

open Action

/-- Nearly the extortioner: the third probability is 1/4 instead of 7/26. -/
noncomputable def nearly : Strategy
  | (cooperate, cooperate) => 11 / 13
  | (cooperate, defect) => 1 / 2
  | (defect, cooperate) => 1 / 4
  | (defect, defect) => 0

-- Lean warns that `hv` is unused, and the AI assistants page quotes that warning
-- as the clue. We silence it here so that the build stays free of warnings.
set_option linter.unusedVariables false in
/-- A repair that compiles and says nothing: the added hypothesis is false. -/
theorem nearly_extorts (q : Strategy) (v : State → ℝ)
    (hv : IsStationary nearly q v) (h_dc : nearly dc = 7 / 26) :
    scoreX v - 1 = 3 * (scoreY v - 1) := by
  norm_num [nearly] at h_dc

#print axioms nearly_extorts

#print axioms extortion
