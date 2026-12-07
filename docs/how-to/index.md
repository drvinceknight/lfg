# How-to guides

These pages answer one question each. They assume that we have finished the
tutorial, or at least that we can read Lean without help, and they do not
build on one another.

## Setup

These get an editor talking to Lean.

- [Set up Neovim for Lean](neovim.md).
- [Set up VS Code for Lean](vscode.md).
- [Read a goal without an infoview](goal-without-infoview.md), for a machine
  where no plugin can be installed.

## Definitions and proofs

These cover the everyday tasks of writing game theory in Lean.

- [Encode a new game](encode-a-game.md), with named actions and a payoff
  function by cases.
- [Write a new definition](write-a-definition.md), and check that it means
  what was intended.
- [Prove an inequality](prove-an-inequality.md), with numbers, symbols or
  products.
- [Prove a statement for every strategy](prove-for-every-strategy.md).
- [Split a proof into cases](split-into-cases.md).
- [Use a hypothesis](use-a-hypothesis.md).
- [Find a lemma](find-a-lemma.md) in Mathlib.
- [Read an error message](read-an-error.md).

## Evolutionary stability and mixed strategies

These go beyond the tutorials, to evolutionarily stable strategies and mixed
strategies.

- [Prove that an ESS is a Nash equilibrium](ess.md), defining evolutionary
  stability along the way.
- [Define expected payoffs for mixed strategies](mixed-payoff.md), using
  Mathlib's standard simplex.
- [Verify a mixed ESS in Hawk-Dove](hawk-dove-ess.md), from the payoff matrix
  to the Nash property.
