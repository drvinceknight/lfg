# Press and Dyson

This tutorial formalises Press and Dyson's discovery that in the iterated
Prisoner's Dilemma a player with a memory of one round can fix a linear relation
between the two long-run payoffs, whatever the opponent does. In particular, a
player can *extort* the opponent, guaranteeing three times the opponent's
surplus over mutual defection.

We assume tutorial 2a, [the Prisoner's
Dilemma](../prisoners-dilemma/01-getting-lean-to-talk-back.md). This tutorial builds on
its files `LeanGT/Hello.lean` and `LeanGT/PrisonersDilemma.lean`, from its first two
chapters, and uses its tactics again. Four new ones are introduced, two to a
chapter: `refine` and `rcases` in chapter 2, and `simp only` and
`linear_combination` in chapter 3. On the game-theory side we assume the reader
has met memory-one strategies and stationary distributions, though both are
defined again as we go.

## Installing Lean

If you have already installed Lean and worked through the first two chapters of
the Prisoner's Dilemma tutorial, skip this section. Otherwise, follow the
[official installation instructions](https://lean-lang.org/install/) for VS Code
and its Lean 4 extension, then create the project in a terminal:

```sh
lake +leanprover/lean4:v4.33.1 new LeanGT math
cd LeanGT
```

Comment out the line `weak.linter.mathlibStandardSet = true` in `lakefile.toml`
with a `#`, open the `LeanGT` directory in VS Code, and work through chapters 1
and 2 of that tutorial to create the two files this one imports.

## The chapters

The tutorial is five chapters.

1. [Memory-one strategies](01-memory-one-strategies.md). States, strategies and
   the extortioner as Lean objects.
2. [The game as a Markov chain](02-the-game-as-a-markov-chain.md). Transitions,
   stationary distributions and long-run payoffs, with one stationary
   distribution checked by hand.
3. [Akin's lemma](03-akins-lemma.md). The one-line observation the whole theory
   rests on.
4. [Extortion](04-extortion.md). The zero-determinant theorem, and a proof that
   the extortioner extorts every opponent.
5. [A converse that fails](05-a-converse-that-fails.md). A strategy that fixes a
   linear relation without being zero-determinant.

Every chapter adds a file under `LeanGT/PressDyson/`. All five together run
to about 200 lines.
