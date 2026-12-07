# 3. The first proof

In this chapter we prove a first statement about the Prisoner's Dilemma: against
a defector, cooperating pays strictly less than defecting. Chapter 4 makes it a
statement about every opponent, chapter 6 a theorem about every symmetric
two-player game, and chapter 7 a theorem about every Prisoner's Dilemma:

<figure markdown="0" style="width:100%;max-width:780px">
<svg width="100%" viewBox="0 0 780 250" role="img" aria-label="The comparison of chapter 3, dominance in chapter 4, and the theorem of chapter 6" style="width:100%;height:auto;font-family:inherit">
<text x="118" y="34" font-size="11" font-weight="400" text-anchor="middle" fill="currentColor" opacity="0.75">opponent</text>
<text x="83.0" y="52" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">C</text>
<text x="46" y="82.0" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">C</text>
<rect x="60" y="60" width="46" height="34" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/><text x="83.0" y="82.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">3</text>
<text x="46" y="116.0" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">D</text>
<rect x="60" y="94" width="46" height="34" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/><text x="83.0" y="116.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">5</text>
<text x="129.0" y="52" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">D</text>
<rect x="106" y="60" width="46" height="34" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/><text x="129.0" y="82.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">0</text>
<rect x="106" y="94" width="46" height="34" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/><text x="129.0" y="116.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">1</text>
<path d="M143 69 V116" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M138 109 L143 116 L148 109" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<text x="28" y="98" font-size="11" font-weight="400" text-anchor="end" fill="currentColor" opacity="0.75">we</text>
<text x="20" y="192" font-size="14" font-weight="700" text-anchor="start" fill="currentColor" opacity="1.0">A</text>
<text x="38" y="192" font-size="12" font-weight="400" text-anchor="start" fill="currentColor" opacity="1.0">Chapter 3: against a defector,</text>
<text x="38" y="209" font-size="12" font-weight="400" text-anchor="start" fill="currentColor" opacity="1.0">defecting pays more (0 &lt; 1).</text>
<text x="373" y="34" font-size="11" font-weight="400" text-anchor="middle" fill="currentColor" opacity="0.75">opponent</text>
<text x="338.0" y="52" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">C</text>
<text x="301" y="82.0" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">C</text>
<rect x="315" y="60" width="46" height="34" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/><text x="338.0" y="82.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">3</text>
<text x="301" y="116.0" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">D</text>
<rect x="315" y="94" width="46" height="34" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/><text x="338.0" y="116.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">5</text>
<path d="M352 69 V116" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M347 109 L352 116 L357 109" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<text x="384.0" y="52" font-size="13" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">D</text>
<rect x="361" y="60" width="46" height="34" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/><text x="384.0" y="82.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">0</text>
<rect x="361" y="94" width="46" height="34" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/><text x="384.0" y="116.0" font-size="15" font-weight="400" text-anchor="middle" fill="currentColor" opacity="1.0">1</text>
<path d="M398 69 V116" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M393 109 L398 116 L403 109" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<text x="283" y="98" font-size="11" font-weight="400" text-anchor="end" fill="currentColor" opacity="0.75">we</text>
<text x="275" y="192" font-size="14" font-weight="700" text-anchor="start" fill="currentColor" opacity="1.0">B</text>
<text x="293" y="192" font-size="12" font-weight="400" text-anchor="start" fill="currentColor" opacity="1.0">Chapter 4: against every opponent.</text>
<text x="293" y="209" font-size="12" font-weight="400" text-anchor="start" fill="currentColor" opacity="1.0">Defection strictly dominates.</text>
<text x="662" y="34" font-size="11" font-weight="400" text-anchor="middle" fill="currentColor" opacity="0.75">opponent</text>
<rect x="570.0" y="60.0" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="570.0" y="87.88" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="570.0" y="115.75999999999999" width="37.72" height="27.88" fill="#D55E00" fill-opacity="0.28" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="570.0" y="143.64" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="607.72" y="60.0" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="607.72" y="87.88" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="607.72" y="115.75999999999999" width="37.72" height="27.88" fill="#D55E00" fill-opacity="0.28" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="607.72" y="143.64" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="645.44" y="60.0" width="37.72" height="27.88" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="645.44" y="87.88" width="37.72" height="27.88" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="645.44" y="115.75999999999999" width="37.72" height="27.88" fill="#D55E00" fill-opacity="0.28" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="645.44" y="143.64" width="37.72" height="27.88" fill="#0072B2" fill-opacity="0.14" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="683.16" y="60.0" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="683.16" y="87.88" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="683.16" y="115.75999999999999" width="37.72" height="27.88" fill="#D55E00" fill-opacity="0.28" stroke="currentColor" stroke-opacity="0.45"/>
<rect x="683.16" y="143.64" width="37.72" height="27.88" fill="none" fill-opacity="0.0" stroke="currentColor" stroke-opacity="0.45"/>
<path d="M588.86 66 V123.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M583.86 116.75999999999999 L588.86 123.75999999999999 L593.86 116.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<path d="M588.86 165.51999999999998 V135.64" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M583.86 142.64 L588.86 135.64 L593.86 142.64" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<path d="M626.58 66 V123.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M621.58 116.75999999999999 L626.58 123.75999999999999 L631.58 116.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<path d="M626.58 165.51999999999998 V135.64" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M621.58 142.64 L626.58 135.64 L631.58 142.64" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<path d="M664.3000000000001 66 V123.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M659.3000000000001 116.75999999999999 L664.3000000000001 123.75999999999999 L669.3000000000001 116.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<path d="M664.3000000000001 165.51999999999998 V135.64" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M659.3000000000001 142.64 L664.3000000000001 135.64 L669.3000000000001 142.64" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<path d="M702.02 66 V123.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M697.02 116.75999999999999 L702.02 123.75999999999999 L707.02 116.75999999999999" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<path d="M702.02 165.51999999999998 V135.64" stroke="#D55E00" stroke-width="2.5" fill="none"/><path d="M697.02 142.64 L702.02 135.64 L707.02 142.64" stroke="#D55E00" stroke-width="2.5" fill="none"/>
<text x="556" y="134.7" font-size="14" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">s</text>
<rect x="645.44" y="60" width="37.72" height="111.52" fill="none" stroke="#0072B2" stroke-width="2.5"/>
<text x="664.3000000000001" y="52" font-size="14" font-weight="700" text-anchor="middle" fill="currentColor" opacity="1.0">s</text>
<text x="538" y="104.2" font-size="11" font-weight="400" text-anchor="end" fill="currentColor" opacity="0.75">we</text>
<text x="530" y="192" font-size="14" font-weight="700" text-anchor="start" fill="currentColor" opacity="1.0">C</text>
<text x="548" y="192" font-size="12" font-weight="400" text-anchor="start" fill="currentColor" opacity="1.0">Chapter 6: any symmetric game. The</text>
<text x="548" y="209" font-size="12" font-weight="400" text-anchor="start" fill="currentColor" opacity="1.0">dominant row s is an equilibrium,</text>
<text x="548" y="226" font-size="12" font-weight="400" text-anchor="start" fill="currentColor" opacity="1.0">and no other row is.</text>
</svg>
<figcaption>Rows are our action and columns the opponent's. Each arrow points
from the worse payoff to the better.</figcaption>
</figure>

Create `LeanGT/FirstProof.lean` and begin the new file with:

```lean4
import LeanGT.PrisonersDilemma

open Action
```

## A check

Before proving anything, we check that the payoffs are what we wrote down:

```lean4
/-- The payoffs are what we wrote down: a check, not a theorem. -/
example : payoff defect cooperate = 5 := by
  norm_num [payoff]
```

This says nothing new about the game, since we defined that payoff to be 5. What
it shows is the shape of every statement in Lean, which is also the shape of a
definition: a colon and something, then `:=` and something. For
`def temptation : ℝ := 5` the thing after the colon was a type, ℝ, and after
`:=` a value of that type, 5. Here the thing after the colon is a statement and
after `:=` a proof of it.

In Lean a statement is a type, and a proof of it is a value of that type, and everything
else in these notes rests on that. `example` means the statement gets no name, because
we will not use it again.

## The statement

The comparison itself gets a name, because chapter 4 uses it:

```lean4
/-- Against a defector, cooperating pays strictly less than defecting. -/
theorem cooperate_lt_defect_against_defect :
    payoff cooperate defect < payoff defect defect := by
  norm_num [payoff]
```

`theorem` is `example` with a name. The name describes the statement: cooperate
is less than defect, against a defector.

## The goal

`by` starts a proof built from tactics. Put the cursor on the `norm_num` line,
line 12, and the infoview shows what is left to prove under Tactic state:

```
⊢ payoff cooperate defect < payoff defect defect
```

![VS Code with FirstProof.lean open, the cursor on the norm_num line of the
theorem, and the infoview showing the goal](../../assets/screenshots/vscode-ch3.png)

This is the *goal*. Assumptions appear above the turnstile `⊢`, and there are
none yet. A tactic changes the goal, and the proof is finished when no goals
remain.

## Why the tactic needs a hint

`norm_num` proves goals that are arithmetic. The `[payoff]` lets it unfold the
definition of `payoff`, turning the goal into `sucker < punishment`, and the
simplification rules of chapter 2 turn that into `0 < 1`. Change the line to a
plain `norm_num` and the proof fails: the `by` is underlined in red, and the
infoview reports the goal it could not close:

```
error: unsolved goals
⊢ payoff cooperate defect < payoff defect defect
```

![VS Code with FirstProof.lean open, the last line reduced to norm_num, a red
underline under by, and the infoview showing unsolved
goals](../../assets/screenshots/vscode-ch3-error.png)

Without the hint, `payoff` is an opaque name to the tactic and there is no
arithmetic to do. Telling a tactic which definitions it may unfold is how most
Lean tactics are steered, and forgetting to is the most common reason one fails.
Put the `[payoff]` back before moving on.

## Where you are

You have proved a first statement. A statement is a type and a proof is a value
of it, `by` starts a tactic proof, the goal is what remains to show, and a tactic
usually needs to be told which definitions to unfold. In chapter 4 you prove the
same kind of comparison against every opponent at once.
