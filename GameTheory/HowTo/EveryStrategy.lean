import GameTheory.HowTo.NewGames

namespace RockPaperScissors

open Hand

/-- Every hand draws against itself. -/
theorem payoff_self (hand : Hand) : payoff hand hand = 0 := by
  cases hand <;> rfl

/-- Rock, Paper, Scissors is zero-sum: what one player wins, the other loses. -/
theorem payoff_zeroSum :
    ∀ first second : Hand, payoff first second = -payoff second first := by
  intro first second
  cases first <;> cases second <;> norm_num [payoff]

end RockPaperScissors
