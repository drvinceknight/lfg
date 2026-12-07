# 5. A converse that fails

Chapter 4 showed that zero-determinant strategies fix a linear relation between
the long-run payoffs against every opponent. A natural question is whether the
converse holds: is every strategy that fixes a relation against every opponent
zero-determinant? It is not, and the counterexample is the simplest strategy
there is.

Create `LeanGT/PressDyson/Converse.lean`.

## Always defecting fixes a relation

A player who always defects never reaches `cc` or `cd`, so at any stationary
distribution only `dc` and `dd` carry weight. Writing \(v_{dc}\) for the weight
on `dc`, our payoff is \(1 + 4 v_{dc}\) and the opponent's is \(1 - v_{dc}\),
so \(-(s_X - 1) = 4\,(s_Y - 1)\) whatever the opponent does:

```lean4
import LeanGT.PressDyson.ZeroDeterminant
import Mathlib.Tactic.Linarith

open Action

/-- Always defecting also fixes a linear relation, against every opponent. -/
theorem allD_relation (q : Strategy) (v : State → ℝ) (hv : IsStationary allD q v) :
    -(scoreX v - 1) = 4 * (scoreY v - 1) := by
  rcases hv with ⟨_, total, steady⟩
  have never_cc := steady cc
  have never_cd := steady cd
  simp only [next, transition, prob, allD, zero_mul, mul_zero, add_zero]
    at never_cc never_cd
  simp only [scoreX, scoreY, payoff, temptation, reward, punishment, sucker]
  linarith
```

The proof follows the sentence above. After `rcases` and the two `have` lines,
`never_cc` and `never_cd` are the stationarity equations for the two states in
which we cooperated. `simp only` unfolds them, and the three extra names in the
list, `zero_mul`, `mul_zero` and `add_zero`, are Mathlib's rules
\(0 \cdot a = 0\), \(a \cdot 0 = 0\) and \(a + 0 = a\). Since always defecting
cooperates with probability zero, every term of each equation is multiplied by
zero, and the rules clear them away. Among the hypotheses, which also name `q`,
`v` and `steady`, are now:

```
total : v cc + v cd + v dc + v dd = 1
never_cc : 0 = v cc
never_cd : 0 = v cd
⊢ -(scoreX v - 1) = 4 * (scoreY v - 1)
```

With the cursor on `linarith`, after the scores have also been unfolded, the
editor shows the same two facts above the goal as a linear equation in the four
weights:

![VS Code with Converse.lean open, the cursor on linarith, and the infoview
showing never_cc : 0 = v cc and never_cd : 0 = v cd above the unfolded
goal](../../assets/screenshots/vscode-press-dyson-ch5.png)

These are the paper argument in Lean's notation: the two states in which we
cooperated carry no weight. After unfolding the scores, the goal is a linear
equation in the four weights, and it follows from `total`, `never_cc` and
`never_cd` by adding and scaling. `linarith`, met in chapter 6 of the Prisoner's
Dilemma tutorial, finds that combination for us. Unlike `linear_combination`, it
searches for the coefficients rather than being told them.

## But it is not zero-determinant

For always defecting, \(\tilde p = (-1, -1, 0, 0)\). If it were a combination
of the payoffs, four linear equations in \(\alpha\), \(\beta\) and \(\gamma\)
would hold at once. They do not:

```lean4
/-- But always defecting is not a zero-determinant strategy. -/
theorem allD_not_zero_determinant :
    ¬ ∃ α β γ : ℝ,
      allD cc - 1 = α * 3 + β * 3 + γ ∧ allD cd - 1 = α * 0 + β * 5 + γ ∧
        allD dc = α * 5 + β * 0 + γ ∧ allD dd = α * 1 + β * 1 + γ := by
  intro claim
  rcases claim with ⟨α, β, γ, h_cc, h_cd, h_dc, h_dd⟩
  simp only [allD] at h_cc h_cd h_dc h_dd
  linarith
```

The proof has the shape of the Prisoner's Dilemma tutorial's proof that mutual
cooperation is not a Nash equilibrium. `¬ P` means `P → False`, so `intro claim`
assumes the statement, and `rcases` takes it apart, naming the three
coefficients and the four equations. After unfolding `allD` the four equations
are linear in \(\alpha\), \(\beta\) and \(\gamma\), and inconsistent: the first,
third and fourth give \(\alpha = -1/10\), \(\beta = -2/5\) and \(\gamma = 1/2\),
and then the second fails. `linarith` finds the contradiction, and a goal of
`False` is exactly what it is for: it works by deriving `False` from the
hypotheses.

## What is true instead

So "fixes a relation against every opponent" does not characterise
zero-determinant strategies. What goes wrong is that always defecting confines
the chain to two states, and on two states any strategy fixes some relation.
The full formalisation proves the corrected statement: outside an explicit
exceptional set of strategies like this one, a strategy that fixes a relation
against enough opponents is zero-determinant. The exceptional set is exactly
where the naive converse fails, and finding it is the kind of result that
formalisation tends to produce, because the proof assistant will not accept the
naive version.

## Where you are

Across five chapters you have formalised memory-one strategies, the Markov chain
of the iterated Prisoner's Dilemma, Akin's lemma, Press and Dyson's
zero-determinant theorem, a certified extortionate strategy, and a
counterexample to the naive converse. The new tactics were `refine`, `rcases`,
`simp only` and `linear_combination`.
