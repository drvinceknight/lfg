# 3. Akin's lemma

Press and Dyson [1] proved their theorem with a determinant, which is where the
name *zero-determinant* comes from. They write the long-run payoffs with 4 by 4
determinants in which one column depends only on our own strategy, and choose
\(p\) to make a determinant vanish. Akin reached the same conclusion without
determinants, through one observation: Theorem 1.3 of [2], whose proof comes from
Appendix A of Hilbe, Nowak and Sigmund [3].

As in chapter 1 of this tutorial, *we* are the player using \(p\), and the opponent
may do anything. At a stationary distribution, the probability that we cooperate
next round equals the probability that we cooperated this round, since both
rounds have the same distribution. This is our own cooperation, not mutual
cooperation. The first probability is \(\sum_s v(s)\,p(s)\), since \(p(s)\) is
our probability of cooperating after state \(s\). The second is
\(v(cc) + v(cd)\), the probability of the two states in which our last action
was to cooperate. So

\[
v(cc)\,(p_1 - 1) + v(cd)\,(p_2 - 1) + v(dc)\,p_3 + v(dd)\,p_4 = 0.
\]

The opponent's strategy \(q\) does not appear. Whatever the opponent does, our
own strategy constrains the stationary distribution, and that is the source of
everything in chapter 4.

Create `LeanGT/PressDyson/Akin.lean` and state the lemma:

```lean4
import LeanGT.PressDyson.Chain
import Mathlib.Tactic.LinearCombination

open Action

/-- **Akin's lemma.** Whatever the opponent plays, at a stationary distribution the
probability of cooperating next round equals the probability of having cooperated
this round. -/
theorem akin (p q : Strategy) (v : State → ℝ) (hv : ∀ t, next p q v t = v t) :
    v cc * (p cc - 1) + v cd * (p cd - 1) + v dc * p dc + v dd * p dd = 0 := by
  have now_cc := hv cc
  have now_cd := hv cd
  simp only [next, transition, prob, Prod.swap_prod_mk] at now_cc now_cd
  linear_combination now_cc + now_cd
```

We assume only the stationarity equations, not that \(v\) is a probability
distribution, and \(p\) and \(q\) are arbitrary functions. The lemma is
algebra, and Lean lets us state exactly as much as the algebra needs.

Akin's theorem is more general in one respect. It allows the opponent any
strategy at all, not only a memory-one one, and holds for any limit of the
averaged distributions of play, by summing the change in our probability of
cooperating over many rounds. With a stationary distribution that sum has a
single term, which is the version we prove.

## The proof

The two `have` lines specialise the stationarity equation to the two states in
which we cooperated, just as the Prisoner's Dilemma tutorial applied `claim` to
`defect` in chapter 5.

The third line is new. `simp only [...]` rewrites with the definitions and rules
in its list, and with nothing else. Here it unfolds `next`, `transition` and
`prob`, and uses `Prod.swap_prod_mk`, Mathlib's rule that swapping \((a, b)\)
gives \((b, a)\), to work out what the opponent sees. We could have used
`norm_num [...]` as in chapter 2, but `norm_num` also does arithmetic and would
rearrange the equations, whereas `simp only` leaves them in the shape of the
paper argument. `at now_cc now_cd` aims it at those two hypotheses rather than
at the goal, as `at tempted` did in the Prisoner's Dilemma tutorial. With the
cursor before the last line, the infoview shows the following, below four lines
that name `p`, `q`, `v` and `hv`:

```
now_cc :
  v cc * (p cc * q (cooperate, cooperate)) + v cd * (p cd * q (defect, cooperate)) +
        v dc * (p dc * q (cooperate, defect)) +
      v dd * (p dd * q (defect, defect)) =
    v cc
now_cd :
  v cc * (p cc * (1 - q (cooperate, cooperate))) + v cd * (p cd * (1 - q (defect, cooperate))) +
        v dc * (p dc * (1 - q (cooperate, defect))) +
      v dd * (p dd * (1 - q (defect, defect))) =
    v cd
⊢ v cc * (p cc - 1) + v cd * (p cd - 1) + v dc * p dc + v dd * p dd = 0
```

In the editor, with the cursor on the `linear_combination` line:

![VS Code with Akin.lean open, the cursor on the linear_combination line, and
the infoview showing the hypotheses now_cc and now_cd above the goal of Akin's
lemma](../../assets/screenshots/vscode-press-dyson-ch3.png)

Here is the paper argument in Lean's own notation. `now_cc` says that the
probability of reaching `cc` next round is `v cc`, and `now_cd` the same for
`cd`. Note the opponent's probabilities: in state `cd` the opponent is asked
about `(defect, cooperate)`, the swap from chapter 1 at work.

Adding the two hypotheses, each \(q\) is multiplied by \(p(s)\) in one and by
\(p(s)\) with a factor \(1 - q\) in the other, so the \(q\) terms cancel and
what remains is the goal. `linear_combination now_cc + now_cd` says exactly
that: the goal is the sum of the two hypotheses, up to rearranging. It
subtracts that sum from the goal and asks `ring` to check that nothing is left.
If the coefficients are wrong, it reports `ring failed` and shows what
remains, which makes finding the right combination a matter of reading the
leftover terms.

`linear_combination` is the right tool whenever a paper proof says "adding
these equations gives". Its coefficients can be any expressions, as chapter 4
shows.

## Where you are

You have proved Akin's lemma for every pair of memory-one strategies, with no
assumption that they are probabilities, and `ring` did the cancellation of the
opponent's strategy. In chapter 4 you turn it into Press and Dyson's theorem.

## References

1. W. H. Press and F. J. Dyson. [Iterated Prisoner's Dilemma contains strategies
   that dominate any evolutionary opponent](https://doi.org/10.1073/pnas.1206569109).
   Proceedings of the National Academy of Sciences, 109(26):10409–10413, 2012.
2. E. Akin. [The iterated prisoner's dilemma: good strategies and their
   dynamics](https://arxiv.org/abs/1211.0969v3). arXiv:1211.0969v3, 2017.
   Theorem 1.3 is on page 10, and the Press-Dyson equation is Theorem 1.7.
3. C. Hilbe, M. A. Nowak and K. Sigmund. [Evolution of extortion in Iterated
   Prisoner's Dilemma games](https://doi.org/10.1073/pnas.1214834110). Proceedings
   of the National Academy of Sciences, 110(17):6913–6918, 2013.
