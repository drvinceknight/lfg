import GameTheory.PrisonersDilemma

open Action

/-- One strategy strictly dominates another if it pays strictly more against
every strategy the opponent might choose. -/
def StrictlyDominates {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (better worse : Strategy) : Prop :=
  ∀ opponent : Strategy, payoffs worse opponent < payoffs better opponent

#check @StrictlyDominates

/-- In the Prisoner's Dilemma, defection strictly dominates cooperation. -/
theorem defect_strictlyDominates_cooperate :
    StrictlyDominates payoff defect cooperate := by
  intro opponent
  cases opponent
  · norm_num [payoff]
  · norm_num [payoff]

/-- The same proof, with both cases handled by a single tactic. -/
example : StrictlyDominates payoff defect cooperate := by
  intro opponent
  cases opponent <;> norm_num [payoff]
