import GameTheory.PrisonersDilemma

open Action

/-- A state is what happened last round: our action, then the opponent's. -/
abbrev State := Action × Action

/-- Mutual cooperation. -/
abbrev cc : State := (cooperate, cooperate)
/-- We cooperated and the opponent defected. -/
abbrev cd : State := (cooperate, defect)
/-- We defected and the opponent cooperated. -/
abbrev dc : State := (defect, cooperate)
/-- Mutual defection. -/
abbrev dd : State := (defect, defect)

/-- A memory-one strategy: the probability of cooperating after each state, with the
state written from the strategy's own point of view. -/
abbrev Strategy := State → ℝ

/-- Always cooperate. -/
def allC : Strategy := fun _ => 1

/-- Always defect. -/
def allD : Strategy := fun _ => 0

/-- Tit for tat: cooperate exactly when the opponent cooperated. -/
def tft : Strategy
  | (_, cooperate) => 1
  | (_, defect) => 0

/-- Press and Dyson's extortionate strategy for the payoffs 3, 0, 5, 1. -/
noncomputable def extortioner : Strategy
  | (cooperate, cooperate) => 11 / 13
  | (cooperate, defect) => 1 / 2
  | (defect, cooperate) => 7 / 26
  | (defect, defect) => 0

/-- Tit for tat after the opponent defected while we cooperated. -/
example : tft cd = 0 := rfl

/-- The opponent sees the state the other way round. -/
example : cd.swap = dc := rfl
