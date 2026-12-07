# Symbols

Every symbol used in these notes that is not on a standard keyboard, with the
abbreviation that types it and what it means in Lean. In either editor a
backslash starts an abbreviation, and most symbols have several spellings; the
one given is the shortest. "First used" gives the tutorial and chapter, so
that 2a.4 is chapter 4 of tutorial 2a.

## Logic

These symbols build statements.

| Symbol | Type    | Meaning                                                | First used                             |
| ------ | ------- | ------------------------------------------------------ | -------------------------------------- |
| `∀`    | `\all`  | for all                                                | [2a.4](../tutorial/prisoners-dilemma/04-quantifiers.md)     |
| `∃`    | `\ex`   | there exists                                           | [how-to](../how-to/write-a-definition.md) |
| `→`    | `\to`   | function type, and implication between statements      | [2a.2](../tutorial/prisoners-dilemma/02-a-game-as-a-lean-object.md) |
| `↔`    | `\iff`  | if and only if                                         | [explanation](../explanation/definitions.md) |
| `∧`    | `\and`  | and                                                    | [how-to](../how-to/ess.md)              |
| `∨`    | `\or`   | or                                                     | [how-to](../how-to/ess.md)              |
| `¬`    | `\not`  | not; `¬ P` means `P → False`                           | [2a.5](../tutorial/prisoners-dilemma/05-nash-equilibrium.md) |

## Order and equality

These compare two values of the same type.

| Symbol | Type  | Meaning                  | First used                             |
| ------ | ----- | ------------------------ | -------------------------------------- |
| `≤`    | `\le` | less than or equal to    | [2a.5](../tutorial/prisoners-dilemma/05-nash-equilibrium.md) |
| `≠`    | `\ne` | not equal; `a ≠ b` means `¬ (a = b)` | [2a.6](../tutorial/prisoners-dilemma/06-the-capstone.md)     |

The symbols `<`, `>` and `=` are on the keyboard.

## Types

These name types of numbers.

| Symbol | Type | Meaning                           | First used                                       |
| ------ | ---- | --------------------------------- | ------------------------------------------------ |
| `ℝ`    | `\R` | the real numbers, from Mathlib    | [2a.1](../tutorial/prisoners-dilemma/01-getting-lean-to-talk-back.md) |
| `ℕ`    | `\N` | the natural numbers, from Lean    | [1.2](../tutorial/odd-numbers/02-checking-one-case.md) |
| `ℤ`    | `\Z` | the integers, from Lean           | [1.4](../tutorial/odd-numbers/04-a-second-proof.md) |
| `↑`    | not typed | a conversion between number types, as the infoview shows it; written `(i : ℤ)` in a file | [1.4](../tutorial/odd-numbers/04-a-second-proof.md) |
| `×`    | `\x` | pairs: `A × B` is the type of pairs `(a, b)` | [2b.1](../tutorial/press-dyson/01-memory-one-strategies.md) |

The symbol `∑`, typed `\sum`, is a finite sum, as in `∑ i ∈ Finset.range 10, f i`, the
sum of `f i` over the numbers `i` from 0 to 9, and `∈`, typed `\in`, reads 'in'.
Both are first used in [1.1](../tutorial/odd-numbers/01-lean-computes.md).

## Greek letters

Greek letters are ordinary names in Lean, typed with a backslash and the start
of the letter's name: `\a` for `α`, `\b` for `β`, `\g` for `γ`, `\e` for `ε`
and `\chi` for `χ`. The [Press and Dyson](../tutorial/press-dyson/index.md)
tutorial uses `α`, `β` and `γ` for the coefficients of a zero-determinant strategy.

## Proof structure

These appear in proofs and in the infoview.

| Symbol  | Type        | Meaning                                                     | First used                             |
| ------- | ----------- | ----------------------------------------------------------- | -------------------------------------- |
| `⊢`     | `\vdash`   | separates the context from the goal; appears in the infoview | [1.2](../tutorial/odd-numbers/02-checking-one-case.md) |
| `·`     | `\.`        | focuses on the first remaining goal                         | [2a.4](../tutorial/prisoners-dilemma/04-quantifiers.md)     |
| `⟨` `⟩` | `\<` `\>`   | builds or takes apart a pair, such as the parts of an `∧`   | [how-to](../how-to/ess.md)             |
| `✝`     | not typed   | marks a hypothesis that has no usable name                  | [how-to](../how-to/ess.md)             |

## Unknown abbreviations

When a symbol is on the screen but its abbreviation is unknown, Neovim's
`:LeanAbbreviationsReverseLookup`, or `\\` with the cursor on the symbol,
lists the abbreviations that produce it. In VS Code, `⌘⌥\` on macOS or
`Ctrl+Alt+\` elsewhere opens a searchable list of symbols to insert.
