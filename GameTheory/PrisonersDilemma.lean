import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

/-- The two actions available to a player in the Prisoner's Dilemma. -/
inductive Action where
  | cooperate
  | defect
  deriving Repr

open Action

/-- The payoff to the first player, with the conventional values: reward 3 for
mutual cooperation, temptation 5, sucker's payoff 0, punishment 1. -/
def payoff : Action → Action → ℝ
  | cooperate, cooperate => 3
  | cooperate, defect => 0
  | defect, cooperate => 5
  | defect, defect => 1

#check Action

#check payoff

#eval cooperate
