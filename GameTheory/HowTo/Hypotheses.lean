import GameTheory.HowTo.NewDefinitions
import GameTheory.Definitions

/-- A hypothesis used whole, with `exact`. -/
example {Strategy : Type} {payoffs : Strategy → Strategy → ℝ} {resident : Strategy}
    (stable : IsESSNashFirst payoffs resident) : IsSymmetricNash payoffs resident := by
  exact stable.1

/-- A hypothesis applied to an argument, and a lemma applied backwards. -/
example {Strategy : Type} {payoffs : Strategy → Strategy → ℝ} {better worse : Strategy}
    (strict : StrictlyDominates payoffs better worse) (opponent : Strategy) :
    payoffs worse opponent ≤ payoffs better opponent := by
  have gap := strict opponent
  apply le_of_lt
  exact gap

/-- A hypothesis that says something exists, unpacked with `obtain`. -/
example {Strategy : Type} {payoffs : Strategy → Strategy → ℝ} {better worse : Strategy}
    (weak : WeaklyDominates payoffs better worse) :
    ∃ opponent : Strategy, payoffs worse opponent ≠ payoffs better opponent := by
  obtain ⟨opponent, gap⟩ := weak.2
  exact ⟨opponent, ne_of_lt gap⟩
