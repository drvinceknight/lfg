# 2. Checking one case

Chapter 1 computed two numbers and we compared them by eye. In this chapter we
state that they are equal, and let Lean prove it.

## A statement and its proof

Add to `OddNumbers.lean`:

```lean4
/-- The first ten odd numbers add up to ten squared. -/
example : ∑ i ∈ Finset.range 10, (2 * i + 1) = 10 ^ 2 := by
  decide
```

Read the shape before the content. After the colon is a statement, and after
`:=` is a proof of it. In Lean a statement is a type, and a proof of it is a value
of that type, in the same way that `100` is a value of type `ℕ`, the natural
numbers. `example` means the statement gets no name. The text between `/--` and
`-/` is a comment describing it.

`by` starts a proof built from *tactics*, and `decide` is a tactic that settles a
statement by computing. Here it works out both sides, finds 100 each time, and
the proof is complete. With the cursor on `decide`, the infoview shows what is
left to prove, the *goal*, after the turnstile `⊢`:

```
⊢ ∑ i ∈ Finset.range 10, (2 * i + 1) = 10 ^ 2
```

![VS Code with the cursor on decide, and the infoview showing the goal and the
message Goals accomplished](../../assets/screenshots/vscode-odd-ch2.png)

## A false statement

Change `10 ^ 2` to `11 ^ 2` and `decide` refuses, underlining itself in red:

```
Tactic `decide` proved that the proposition
  ∑ i ∈ Finset.range 10, (2 * i + 1) = 11 ^ 2
is false
```

![VS Code with the statement changed to 11 squared, decide underlined in red, and
the infoview reporting that the proposition is
false](../../assets/screenshots/vscode-odd-ch2-error.png)

Lean does not accept a proof of something false. Put the `10` back before moving
on.

## What one case does not show

`decide` checked one case, \(n = 10\). It could check \(n = 20\) or \(n = 100\) the
same way, but no number of cases is a proof that the formula holds for every
\(n\). For that we need an argument, which is chapter 3.
