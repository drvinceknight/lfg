import GameTheory.Equilibria

/-- A strategy is a best response to an opponent's strategy if no alternative
pays more against it. -/
def IsBestResponse {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (response opponent : Strategy) : Prop :=
  ∀ alternative : Strategy, payoffs alternative opponent ≤ payoffs response opponent

/-- A symmetric Nash equilibrium is exactly a strategy that is a best response to
itself, and Lean sees this by unfolding the definitions. -/
theorem isSymmetricNash_iff_isBestResponse {Strategy : Type}
    {payoffs : Strategy → Strategy → ℝ} {candidate : Strategy} :
    IsSymmetricNash payoffs candidate ↔ IsBestResponse payoffs candidate candidate :=
  Iff.rfl

/-- One strategy weakly dominates another if it never pays less and sometimes pays
strictly more. -/
def WeaklyDominates {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (better worse : Strategy) : Prop :=
  (∀ opponent : Strategy, payoffs worse opponent ≤ payoffs better opponent) ∧
    ∃ opponent : Strategy, payoffs worse opponent < payoffs better opponent

/-- Strict dominance implies weak dominance, provided there is at least one
strategy for the opponent to play. -/
theorem StrictlyDominates.weaklyDominates {Strategy : Type} [Nonempty Strategy]
    {payoffs : Strategy → Strategy → ℝ} {better worse : Strategy}
    (strict : StrictlyDominates payoffs better worse) :
    WeaklyDominates payoffs better worse := by
  constructor
  · intro opponent
    exact le_of_lt (strict opponent)
  · obtain ⟨opponent⟩ := ‹Nonempty Strategy›
    exact ⟨opponent, strict opponent⟩
