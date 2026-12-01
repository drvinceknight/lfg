import GameTheory.PressDyson.Strategies
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

open Action

/-- The probability of playing an action when the probability of cooperating is `x`. -/
def prob (x : ℝ) : Action → ℝ
  | cooperate => x
  | defect => 1 - x

/-- The probability of moving from state `s` to state `t` when we play `p` and the
opponent plays `q`. The opponent reads the state the other way round, as `s.swap`. -/
def transition (p q : Strategy) (s t : State) : ℝ :=
  prob (p s) t.1 * prob (q s.swap) t.2

/-- The probability of being in state `t` next round, when the current state has
distribution `v`. -/
def next (p q : Strategy) (v : State → ℝ) (t : State) : ℝ :=
  v cc * transition p q cc t + v cd * transition p q cd t +
    v dc * transition p q dc t + v dd * transition p q dd t

/-- A stationary distribution: probabilities that one round of play leaves unchanged. -/
def IsStationary (p q : Strategy) (v : State → ℝ) : Prop :=
  (∀ s, 0 ≤ v s) ∧ v cc + v cd + v dc + v dd = 1 ∧ ∀ t, next p q v t = v t

/-- Our long-run payoff under the distribution `v`. -/
def scoreX (v : State → ℝ) : ℝ :=
  v cc * payoff cooperate cooperate + v cd * payoff cooperate defect +
    v dc * payoff defect cooperate + v dd * payoff defect defect

/-- The opponent's long-run payoff under the distribution `v`. -/
def scoreY (v : State → ℝ) : ℝ :=
  v cc * payoff cooperate cooperate + v cd * payoff defect cooperate +
    v dc * payoff cooperate defect + v dd * payoff defect defect

/-- The extortioner against an unconditional cooperator settles here. -/
noncomputable def settled : State → ℝ
  | (cooperate, cooperate) => 7 / 11
  | (cooperate, defect) => 0
  | (defect, cooperate) => 4 / 11
  | (defect, defect) => 0

/-- One of the four stationarity equations, checked on its own. -/
example : next extortioner allC settled cc = settled cc := by
  norm_num [next, transition, prob, extortioner, allC, settled]

/-- `settled` is a stationary distribution of the extortioner against `allC`. -/
theorem settled_isStationary : IsStationary extortioner allC settled := by
  refine ⟨?_, ?_, ?_⟩
  · intro s
    rcases s with ⟨a, b⟩
    cases a <;> cases b <;> norm_num [settled]
  · norm_num [settled]
  · intro t
    rcases t with ⟨a, b⟩
    cases a <;> cases b <;>
      norm_num [next, transition, prob, extortioner, allC, settled]

/-- The two long-run payoffs: the extortioner gets 41/11 and the cooperator 21/11. -/
theorem settled_scores : scoreX settled = 41 / 11 ∧ scoreY settled = 21 / 11 := by
  norm_num [scoreX, scoreY, settled, payoff]
