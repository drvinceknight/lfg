import GameTheory.PrisonersDilemma

open Action

/-- The temptation payoff is five. -/
example : payoff defect cooperate = 5 := by
  norm_num [payoff]

/-- The same equation, closed by computation rather than by a tactic. -/
example : payoff defect cooperate = 5 := rfl

/-- Against a defector, cooperating pays strictly less than defecting. -/
theorem cooperate_lt_defect_against_defect :
    payoff cooperate defect < payoff defect defect := by
  norm_num [payoff]
