import LeanGT.PrisonersDilemma

open Action

/-- The payoffs are what we wrote down: a check, not a theorem. -/
example : payoff defect cooperate = 5 := by
  norm_num [payoff]

/-- Against a defector, cooperating pays strictly less than defecting. -/
theorem cooperate_lt_defect_against_defect :
    payoff cooperate defect < payoff defect defect := by
  norm_num [payoff]
