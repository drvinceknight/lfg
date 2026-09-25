import GameTheory.Dominance

open Action

/-- The dominance proof again, with the goal state printed at each step so that
it reaches the build output rather than only the infoview. -/
example : StrictlyDominates payoff defect cooperate := by
  trace_state
  intro opponent
  trace_state
  cases opponent <;> norm_num [payoff]
