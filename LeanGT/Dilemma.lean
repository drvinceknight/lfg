import LeanGT.Capstone

open Action

/-- In any game on two actions where defecting pays more, both against a cooperator
and against a defector, defection is strictly dominant. -/
theorem defect_strictlyDominant_of_lt {game : Action → Action → ℝ}
    (greedy : game cooperate cooperate < game defect cooperate)
    (fearful : game cooperate defect < game defect defect) :
    StrictlyDominant game defect := by
  intro other different opponent
  cases other
  · cases opponent
    · exact greedy
    · exact fearful
  · contradiction

/-- In every Prisoner's Dilemma, mutual defection is the only symmetric Nash
equilibrium. -/
theorem dilemma {game : Action → Action → ℝ}
    (greedy : game cooperate cooperate < game defect cooperate)
    (fearful : game cooperate defect < game defect defect)
    (strategy : Action) (equilibrium : IsSymmetricNash game strategy) :
    strategy = defect :=
  (defect_strictlyDominant_of_lt greedy fearful).eq_of_isSymmetricNash equilibrium

/-- The game of chapter 2 is a Prisoner's Dilemma. -/
example (strategy : Action) (equilibrium : IsSymmetricNash payoff strategy) :
    strategy = defect :=
  dilemma (by norm_num [payoff]) cooperate_lt_defect_against_defect strategy equilibrium
