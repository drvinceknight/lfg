import GameTheory.Equilibria

namespace StagHunt

/-- The two actions in the Stag Hunt. -/
inductive Choice where
  | stag
  | hare
  deriving Repr

open Choice

/-- The payoff to the first player: 4 for hunting stag together, nothing for
hunting stag alone, and 3 for hunting hare whatever the other player does. -/
def payoff : Choice → Choice → ℝ
  | stag, stag => 4
  | stag, hare => 0
  | hare, stag => 3
  | hare, hare => 3

/-- Hunting stag together is a symmetric Nash equilibrium. -/
theorem stag_isSymmetricNash : IsSymmetricNash payoff stag := by
  intro deviation
  cases deviation <;> norm_num [payoff]

/-- So is hunting hare together. -/
theorem hare_isSymmetricNash : IsSymmetricNash payoff hare := by
  intro deviation
  cases deviation <;> norm_num [payoff]

end StagHunt

namespace RockPaperScissors

/-- The three hands in Rock, Paper, Scissors. -/
inductive Hand where
  | rock
  | paper
  | scissors
  deriving Repr

open Hand

/-- The payoff to the first player: 1 for a win, -1 for a loss, 0 for a draw.
The last line covers every pair not listed above it. -/
def payoff : Hand → Hand → ℝ
  | rock, scissors => 1
  | scissors, paper => 1
  | paper, rock => 1
  | scissors, rock => -1
  | paper, scissors => -1
  | rock, paper => -1
  | _, _ => 0

/-- No hand is a symmetric Nash equilibrium: against rock, paper does better. -/
theorem not_rock_isSymmetricNash : ¬ IsSymmetricNash payoff rock := by
  intro claim
  have beaten := claim paper
  norm_num [payoff] at beaten

end RockPaperScissors
