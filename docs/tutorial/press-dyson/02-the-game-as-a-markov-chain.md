# 2. The game as a Markov chain

When two memory-one strategies play, the state of each round depends only on
the state of the round before. The game is a Markov chain on the four states,
and the long-run payoffs are averages over its stationary distribution. This
chapter defines the chain, its stationary distributions and the payoffs, and
checks one stationary distribution by hand.

Create `GameTheory/PressDyson/Chain.lean`, add it to `GameTheory.lean`, and
begin:

```lean4
import GameTheory.PressDyson.Strategies
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

open Action

/-- The probability of playing an action when the probability of cooperating is `x`. -/
def prob (x : ℝ) : Action → ℝ
  | cooperate => x
  | defect => 1 - x
```

## Transitions

From state \(s\) we cooperate with probability \(p(s)\) and, independently,
the opponent cooperates with probability \(q\) evaluated at the state as the
opponent sees it:

```lean4
/-- The probability of moving from state `s` to state `t` when we play `p` and the
opponent plays `q`. The opponent reads the state the other way round, as `s.swap`. -/
def transition (p q : Strategy) (s t : State) : ℝ :=
  prob (p s) t.1 * prob (q s.swap) t.2
```

`t.1` and `t.2` are the two components of the next state: our action and the
opponent's. This one line is the whole of Press and Dyson's sixteen-entry
transition matrix. The full formalisation checks it entry by entry against
their figure; here we take it on trust, since each entry is a product of two
probabilities and nothing more.

## Stationary distributions

If the current state has distribution \(v\), the next has distribution

\[
v'(t) = \sum_{s} v(s)\, P(s, t).
\]

With four states we write the sum out in full, which keeps every proof in this
path down to arithmetic:

```lean4
/-- The probability of being in state `t` next round, when the current state has
distribution `v`. -/
def next (p q : Strategy) (v : State → ℝ) (t : State) : ℝ :=
  v cc * transition p q cc t + v cd * transition p q cd t +
    v dc * transition p q dc t + v dd * transition p q dd t
```

A stationary distribution is a probability distribution that one round of play
leaves unchanged:

```lean4
/-- A stationary distribution: probabilities that one round of play leaves unchanged. -/
def IsStationary (p q : Strategy) (v : State → ℝ) : Prop :=
  (∀ s, 0 ≤ v s) ∧ v cc + v cd + v dc + v dd = 1 ∧ ∀ t, next p q v t = v t
```

The definition is a conjunction of three statements, so a proof of
`IsStationary p q v` is three proofs, one for each. We do not prove here that a
stationary distribution always exists; it does, by a compactness argument, and
the full formalisation proves it.

## Long-run payoffs

The long-run payoff is the payoff in each state weighted by how often the state
occurs. The opponent's payoff swaps the arguments of `payoff`, just as its
strategy swapped the state:

```lean4
/-- Our long-run payoff under the distribution `v`. -/
def scoreX (v : State → ℝ) : ℝ :=
  v cc * payoff cooperate cooperate + v cd * payoff cooperate defect +
    v dc * payoff defect cooperate + v dd * payoff defect defect

/-- The opponent's long-run payoff under the distribution `v`. -/
def scoreY (v : State → ℝ) : ℝ :=
  v cc * payoff cooperate cooperate + v cd * payoff defect cooperate +
    v dc * payoff cooperate defect + v dd * payoff defect defect
```

## A stationary distribution, checked

When the extortioner meets an unconditional cooperator, the opponent always
cooperates, so only `cc` and `dc` occur. Solving the two-state chain by hand
gives the distribution \((7/11, 0, 4/11, 0)\):

```lean4
/-- The extortioner against an unconditional cooperator settles here. -/
noncomputable def settled : State → ℝ
  | (cooperate, cooperate) => 7 / 11
  | (cooperate, defect) => 0
  | (defect, cooperate) => 4 / 11
  | (defect, defect) => 0
```

Before proving that the whole distribution is stationary, check one equation.
Stationarity at `cc` says that the probability of being in `cc` next round,
`next extortioner allC settled cc`, equals `settled cc`:

```lean4
/-- One of the four stationarity equations, checked on its own. -/
example : next extortioner allC settled cc = settled cc := by
  norm_num [next, transition, prob, extortioner, allC, settled]
```

This is chapter 3 of the first path again: a statement that is arithmetic once
the definitions are unfolded, and a `norm_num` told which definitions it may
unfold. The list is long only because every name in it stands between the goal
and the arithmetic. Unfolded, the goal is
\(\tfrac{7}{11} \cdot \tfrac{11}{13} + \tfrac{4}{11} \cdot \tfrac{7}{26} =
\tfrac{7}{11}\), a sum of four products of which two vanish.

The full statement asks for three things: every weight is non-negative, the
weights sum to one, and every one of the four equations holds. Here is the
proof:

```lean4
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
```

The one new tactic is `refine`. The definition of `IsStationary` is a
conjunction of three statements, and `refine ⟨?_, ?_, ?_⟩` says that we will
prove it by proving each part, with every `?_` becoming a goal of its own. The
three bullets then handle the three goals in order.

With the cursor at the end of the `refine` line, the infoview lists the three
goals, labelled `refine_1` to `refine_3`, one for each part of the definition:

![VS Code with Chain.lean open, the cursor at the end of the refine line, and
the infoview showing three goals: the weights are non-negative, they sum to
one, and every state satisfies the stationarity
equation](../../assets/screenshots/vscode-press-dyson-ch2.png)

The second goal, that the weights sum to one, is a single `norm_num`. The first
and third are statements about every state, and they use only tools from the
first path. `intro` names an arbitrary state, `rcases` splits it into its two
actions, as it split a conjunction in the capstone, and `cases a <;> cases b`
splits each action, giving the four states, exactly as in the first path's
chapter 4. The third bullet thus produces the four equations of which we
checked one above, and `<;>` hands each to the same `norm_num`.

The payoffs follow directly:

```lean4
/-- The two long-run payoffs: the extortioner gets 41/11 and the cooperator 21/11. -/
theorem settled_scores : scoreX settled = 41 / 11 ∧ scoreY settled = 21 / 11 := by
  norm_num [scoreX, scoreY, settled, payoff]
```

Notice the relation between the two. The extortioner's surplus over mutual
defection is \(41/11 - 1 = 30/11\), and the cooperator's is
\(21/11 - 1 = 10/11\): exactly a third. That is not a coincidence of this
opponent, and chapter 4 proves that it holds against every one.

## Where we are

We have the Markov chain of the iterated game, its stationary distributions and
the long-run payoffs, and we have checked one stationary distribution and its
payoffs. In chapter 3 we prove the lemma that makes Press and Dyson's theorem
easy.
