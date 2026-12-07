# Lean for Game Theorists

These notes teach the Lean theorem prover to readers who already know game
theory. We assume that the reader is comfortable with normal-form games, mixed
strategies, Nash equilibria and evolutionarily stable strategies, and has never
written a line of Lean. Every Lean idea is earned as it appears; none of the
game theory is explained.

There are three tutorials. The first proves a formula about the odd numbers, by
computation, by induction and by telescoping. The second proves that in every
Prisoner's Dilemma, mutual defection is the only symmetric Nash equilibrium. The
third continues from the second to Press and Dyson's zero-determinant strategies
for the iterated Prisoner's Dilemma.

The notes follow the [Diátaxis](https://diataxis.fr) split.

## [Tutorial](tutorial/index.md)

Three tutorials, each followed in order, typing along the way. Tutorial 1, on the
odd numbers, is the place to start. Tutorial 2a proves the theorem about the
Prisoner's Dilemma, and tutorial 2b continues from it to Press and Dyson's
zero-determinant strategies, including a proof that an extortionate strategy
extorts every opponent.

## [How-to guides](how-to/index.md)

Short answers to specific questions, for readers already comfortable with Lean:
setting up an editor, encoding a new payoff matrix, reading an error message,
proving that an evolutionarily stable strategy is a Nash equilibrium, and working
with mixed strategies.

## [Reference](reference/index.md)

Every tactic and symbol the notes use, what each does, how to type it and where
it first appears.

## [Explanation](explanation/index.md)

Why formalisation behaves as it does. What Lean and Mathlib each are and where
Lean came from, why `decide` fails on the reals, why definitions are harder than
proofs, where the road to Nash's existence theorem leads, and what to check
in a proof that an AI assistant wrote.

## Versions

Everything here is built against Lean 4.33.1 and Mathlib `v4.33.1`. Both are
pinned in the repository, and every Lean block on these pages is checked
against a file that compiles.
