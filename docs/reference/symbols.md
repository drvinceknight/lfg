# Symbols

Every symbol used in these notes that is not on a standard keyboard, with the
abbreviation that types it and what it means in Lean. In either editor a
backslash starts an abbreviation, and most symbols have several spellings; the
one given is the shortest.

## Logic

These symbols build statements.

| Symbol | Type    | Meaning                                                | First used                             |
| ------ | ------- | ------------------------------------------------------ | -------------------------------------- |
| `∀`    | `\all`  | for all                                                | [4](../tutorial/04-quantifiers.md)     |
| `∃`    | `\ex`   | there exists                                           | [how-to](../how-to/write-a-definition.md) |
| `→`    | `\to`   | function type, and implication between statements      | [2](../tutorial/02-a-game-as-a-lean-object.md) |
| `↔`    | `\iff`  | if and only if                                         | [explanation](../explanation/definitions.md) |
| `∧`    | `\and`  | and                                                    | [5](../tutorial/05-two-definitions.md) |
| `∨`    | `\or`   | or                                                     | [5](../tutorial/05-two-definitions.md) |
| `¬`    | `\not`  | not; `¬ P` means `P → False`                           | [5](../tutorial/05-two-definitions.md) |

## Order and equality

These compare two values of the same type.

| Symbol | Type  | Meaning                  | First used                             |
| ------ | ----- | ------------------------ | -------------------------------------- |
| `≤`    | `\le` | less than or equal to    | [5](../tutorial/05-two-definitions.md) |
| `≠`    | `\ne` | not equal; `a ≠ b` means `¬ (a = b)` | [5](../tutorial/05-two-definitions.md) |

The symbols `<`, `>` and `=` are on the keyboard.

## Types

These name types of numbers.

| Symbol | Type | Meaning                           | First used                                       |
| ------ | ---- | --------------------------------- | ------------------------------------------------ |
| `ℝ`    | `\R` | the real numbers, from Mathlib    | [1](../tutorial/01-getting-lean-to-talk-back.md) |
| `ℕ`    | `\N` | the natural numbers, from Lean    | [explanation](../explanation/computation.md)     |
| `×`    | `\x` | pairs: `A × B` is the type of pairs `(a, b)` | [Press and Dyson 1](../tutorial/press-dyson/01-memory-one-strategies.md) |

The symbol `∑`, typed `\sum`, is a finite sum, as in `∑ first, f first`, the
sum of `f` over every value of `first`. It is first used in [Define expected
payoffs for mixed strategies](../how-to/mixed-payoff.md).

## Greek letters

Greek letters are ordinary names in Lean, typed with a backslash and the start
of the letter's name: `\a` for `α`, `\b` for `β`, `\g` for `γ`, `\e` for `ε`
and `\chi` for `χ`. The [Press and Dyson](../tutorial/press-dyson/index.md)
path uses `α`, `β` and `γ` for the coefficients of a zero-determinant strategy.

## Proof structure

These appear in proofs and in the infoview.

| Symbol  | Type        | Meaning                                                     | First used                             |
| ------- | ----------- | ----------------------------------------------------------- | -------------------------------------- |
| `⊢`     | `\vdash`   | separates the context from the goal; appears in the infoview | [3](../tutorial/03-the-first-proof.md) |
| `·`     | `\.`        | focuses on the first remaining goal                         | [4](../tutorial/04-quantifiers.md)     |
| `⟨` `⟩` | `\<` `\>`   | builds or takes apart a pair, such as the parts of an `∧`   | [6](../tutorial/06-the-capstone.md)    |
| `✝`     | not typed   | marks a hypothesis that has no usable name                  | [6](../tutorial/06-the-capstone.md)    |

## Unknown abbreviations

When a symbol is on the screen but its abbreviation is unknown, Neovim's
`:LeanAbbreviationsReverseLookup`, or `\\` with the cursor on the symbol,
lists the abbreviations that produce it. In VS Code, `⌘⌥\` on macOS or
`Ctrl+Alt+\` elsewhere opens a searchable list of symbols to insert.
