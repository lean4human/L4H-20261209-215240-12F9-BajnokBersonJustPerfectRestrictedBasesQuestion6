import Mathlib

open scoped BigOperators

/-- Unique representations by the sum of at most `s` distinct elements of `A`. -/
def BajnokBersonJustQ6.IsPerfectRestrictedBasis {G : Type} [AddCommGroup G]
    [DecidableEq G] (s : ℕ) (A : Finset G) : Prop :=
  ∀ g : G, ∃! T : Finset G, T ⊆ A ∧ T.card ≤ s ∧ ∑ x ∈ T, x = g

/-- The existence question in Bajnok, Berson and Just, Question 6. -/
def wishpool_target_prop : Prop :=
  ∃ (G : Type) (groupInst : AddCommGroup G) (_finiteInst : Fintype G)
    (decEqInst : DecidableEq G) (s : ℕ) (A : Finset G),
    letI : AddCommGroup G := groupInst
    letI : DecidableEq G := decEqInst
    1 ≤ s ∧ A.card = s + 1 ∧ BajnokBersonJustQ6.IsPerfectRestrictedBasis s A ∧
      ¬ IsAddCyclic G
