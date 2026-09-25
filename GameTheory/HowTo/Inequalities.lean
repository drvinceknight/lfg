import GameTheory.Dominance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

open Action

/-- The Prisoner's Dilemma with its four payoffs left as symbols. -/
def symbolicPayoff (temptation reward punishment sucker : ℝ) : Action → Action → ℝ
  | cooperate, cooperate => reward
  | cooperate, defect => sucker
  | defect, cooperate => temptation
  | defect, defect => punishment

/-- Whenever temptation exceeds reward and punishment exceeds the sucker's payoff,
defection strictly dominates cooperation. -/
theorem symbolic_defect_strictlyDominates_cooperate
    {temptation reward punishment sucker : ℝ}
    (greedy : reward < temptation) (fearful : sucker < punishment) :
    StrictlyDominates (symbolicPayoff temptation reward punishment sucker)
      defect cooperate := by
  intro opponent
  cases opponent
  · simp only [symbolicPayoff]
    linarith
  · simp only [symbolicPayoff]
    linarith

/-- Mixing towards a better payoff never pays less than the worse one alone. -/
example (probability reward sucker : ℝ) (lower : 0 ≤ probability)
    (ordered : sucker ≤ reward) :
    sucker ≤ probability * reward + (1 - probability) * sucker := by
  nlinarith

/-- A square is never negative. -/
example (probability other : ℝ) : 0 ≤ (probability - other) ^ 2 := by
  positivity
