import LeanGT.Hello
import Mathlib.Tactic.NormNum

/-- The two actions available to a player in the Prisoner's Dilemma. -/
inductive Action where
  | cooperate
  | defect

open Action

/-- The reward for mutual cooperation. -/
def reward : ℝ := 3

/-- The punishment for mutual defection. -/
def punishment : ℝ := 1

/-- The sucker's payoff, for cooperating with a defector. -/
def sucker : ℝ := 0

attribute [simp] temptation reward punishment sucker

/-- The payoff to the first player. -/
def payoff : Action → Action → ℝ
  | cooperate, cooperate => reward
  | cooperate, defect => sucker
  | defect, cooperate => temptation
  | defect, defect => punishment

#check Action

#check payoff
