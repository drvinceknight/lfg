# 4. Extortion

Akin's lemma says that a certain weighted sum vanishes, with weights
\(\tilde p = (p_1 - 1, p_2 - 1, p_3, p_4)\). Suppose we choose \(p\) so that
\(\tilde p\) is a combination of the two players' payoffs in each state:

\[
\tilde p(s) = \alpha\, S_X(s) + \beta\, S_Y(s) + \gamma.
\]

Then the weighted sum is \(\alpha s_X + \beta s_Y + \gamma\), and Akin's lemma
says it is zero. Such a \(p\) is a *zero-determinant* strategy, and it fixes a
linear relation between the long-run payoffs whatever the opponent does.

Create `LeanGT/PressDyson/ZeroDeterminant.lean` and state the theorem. With
payoffs 3, 0, 5 and 1, the four conditions on \(\tilde p\) read:

```lean4
import LeanGT.PressDyson.Akin

open Action

/-- **The zero-determinant theorem.** If `p` minus "did we cooperate" is a fixed
combination of the two players' payoffs, every stationary distribution satisfies the
same linear relation between the long-run payoffs, whatever the opponent does. -/
theorem zero_determinant (p q : Strategy) (v : State → ℝ) (α β γ : ℝ)
    (h_cc : p cc - 1 = α * 3 + β * 3 + γ)
    (h_cd : p cd - 1 = α * 0 + β * 5 + γ)
    (h_dc : p dc = α * 5 + β * 0 + γ)
    (h_dd : p dd = α * 1 + β * 1 + γ)
    (hv : IsStationary p q v) :
    α * scoreX v + β * scoreY v + γ = 0 := by
  rcases hv with ⟨_, total, steady⟩
  have lemma_of_akin := akin p q v steady
  rw [h_cc, h_cd, h_dc, h_dd] at lemma_of_akin
  simp only [scoreX, scoreY, payoff, temptation, reward, punishment, sucker]
  linear_combination lemma_of_akin - γ * total
```

The proof follows the paragraph above. `rcases`, which took a pair apart in
chapter 2, also takes apart a conjunction: the stationarity hypothesis has three
components, and the pattern names the last two and discards the first, which
says the probabilities are non-negative and which the proof never needs. Akin's
lemma applies to the third. Rewriting with the four conditions replaces each
\(\tilde p(s)\) by its combination of payoffs, and unfolding the scores turns
the goal into arithmetic.

The last line is a linear combination with a non-constant coefficient. Akin's
lemma gives \(\alpha s_X + \beta s_Y + \gamma\,(v_{cc} + v_{cd} + v_{dc} +
v_{dd}) = 0\), and the probabilities sum to one, so we subtract \(\gamma\)
times that equation. This is the only place the theorem uses that \(v\) is a
probability distribution.

## The extortioner extorts

Press and Dyson's extortioner is the zero-determinant strategy with
\(\alpha = 1/26\), \(\beta = -3/26\) and \(\gamma = 1/13\). The relation it
fixes, \(s_X/26 - 3 s_Y/26 + 1/13 = 0\), is \(s_X - 1 = 3\,(s_Y - 1)\) once
multiplied by 26: our surplus over mutual defection is three times the
opponent's.

```lean4
/-- **Extortion.** Against every opponent, the extortioner's surplus over mutual
defection is three times the opponent's. -/
theorem extortion (q : Strategy) (v : State → ℝ)
    (hv : IsStationary extortioner q v) :
    scoreX v - 1 = 3 * (scoreY v - 1) := by
  have h := zero_determinant extortioner q v (1 / 26) (-3 / 26) (1 / 13)
    (by norm_num [extortioner]) (by norm_num [extortioner])
    (by norm_num [extortioner]) (by norm_num [extortioner]) hv
  linear_combination 26 * h
```

The `have` line applies `zero_determinant` like a function, as the Prisoner's
Dilemma tutorial applied `claim` to `defect`, giving it the strategies, the
distribution and the three coefficients. Its next four arguments are proofs of
its four conditions, and each is written in place: `(by norm_num [extortioner])`
is a tactic proof, exactly like the ones that follow `:=`, wrapped in brackets
so that it can sit in an argument list. The four of them check the four
conditions, one per state: for example \(7/26 = 5/26 + 0 + 2/26\) in state `dc`.
The last argument, `hv`, is the stationarity hypothesis. The opponent `q` is a
variable, so the theorem holds for every memory-one opponent at once. That is
the content of "whatever the opponent does", and in Lean it is simply the
absence of any assumption about `q`.

Chapter 2's numbers are an instance:

```lean4
/-- The relation in action: against `allC`, 41/11 − 1 is three times 21/11 − 1. -/
example : scoreX settled - 1 = 3 * (scoreY settled - 1) :=
  extortion allC settled settled_isStationary
```

## Breaking it

To see the theorem fail, add a strategy to the end of the file that
is nearly the extortioner, with its third probability changed from 7/26 to 1/4,
a difference of less than 0.02, and try the same proof:

<!-- lean-block: no-check -->
```lean4
/-- Nearly the extortioner: the third probability is 1/4 instead of 7/26. -/
noncomputable def nearly : Strategy
  | (cooperate, cooperate) => 11 / 13
  | (cooperate, defect) => 1 / 2
  | (defect, cooperate) => 1 / 4
  | (defect, defect) => 0

theorem nearly_extorts (q : Strategy) (v : State → ℝ)
    (hv : IsStationary nearly q v) :
    scoreX v - 1 = 3 * (scoreY v - 1) := by
  have h := zero_determinant nearly q v (1 / 26) (-3 / 26) (1 / 13)
    (by norm_num [nearly]) (by norm_num [nearly])
    (by norm_num [nearly]) (by norm_num [nearly]) hv
  linear_combination 26 * h
```

Lean underlines the third `norm_num`, the first on its line, and reports:

```
error: unsolved goals
q : Strategy
v : State → ℝ
hv : IsStationary nearly q v
⊢ False
```

In the editor the third `norm_num` is underlined in red, and the infoview shows
the goal it could not close:

![VS Code with ZeroDeterminant.lean open, the nearly extortionate strategy added
at the end, a red underline on the third norm_num, and the infoview showing the
goal False](../../assets/screenshots/vscode-press-dyson-ch4.png)

`norm_num` reduced the condition for state `dc`, \(1/4 = 5/26 + 2/26\), to
`False` and stopped. The other three conditions still hold, and the message
points at the one that does not. Delete the two additions before going on.

## Where you are

You have proved Press and Dyson's theorem: every zero-determinant strategy fixes
a linear relation between the long-run payoffs, against every memory-one
opponent. As a corollary, \((11/13, 1/2, 7/26, 0)\) extorts every opponent with
factor 3. In chapter 5 you ask whether the zero-determinant strategies are the
only ones that can do this.
