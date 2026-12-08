import Mathlib.Analysis.Matrix.Order

open scoped BigOperators

/-- The ordered derivative sums the products obtained by omitting one factor. -/
def KushelTyaglov.orderedDeriv {A : Type} [Ring A] {d : ℕ}
    (a : Fin d → A) (z : A) : A :=
  ∑ j : Fin d, ((List.ofFn fun i => z - a i).eraseIdx j).prod

/-- Krishna's Conjecture 2.4 with the two printed summation bounds n read as d. -/
def wishpool_target_prop : Prop :=
  ∀ (A : Type) [CStarAlgebra A] [PartialOrder A] [StarOrderedRing A] (d : ℕ),
    2 ≤ d → ∀ (a : Fin d → A) (b : Fin (d - 1) → A),
    (∀ z : A, KushelTyaglov.orderedDeriv a z = d • (List.ofFn fun k => z - b k).prod) →
    let S := ∑ j, a j
    let T := (∑ j, a j ^ 2) - (1 / (d : ℂ) ^ 2) • S ^ 2
    ((∑ k, (b k * star (b k)) ^ 2) ≤
      (((d : ℂ) - 6) / d) • (∑ j, (a j * star (a j)) ^ 2) +
      (1 / (d : ℂ) ^ 2) • (∑ j, a j * star (a j)) ^ 2 +
      (1 / (d : ℂ) ^ 2) • (T * star T) +
      (2 / (d : ℂ)) • (∑ j, a j * (a j + (1 / (d : ℂ)) • S) *
        star (a j + (1 / (d : ℂ)) • S) * star (a j)) -
      (4 / (d : ℂ) ^ 3) • (∑ j, a j * S * star S * star (a j))) ∧
    ((∑ k, (star (b k) * b k) ^ 2) ≤
      (((d : ℂ) - 6) / d) • (∑ j, (star (a j) * a j) ^ 2) +
      (1 / (d : ℂ) ^ 2) • (∑ j, star (a j) * a j) ^ 2 +
      (1 / (d : ℂ) ^ 2) • (star T * T) +
      (2 / (d : ℂ)) • (∑ j, star (a j) * star (a j + (1 / (d : ℂ)) • S) *
        (a j + (1 / (d : ℂ)) • S) * a j) -
      (4 / (d : ℂ) ^ 3) • (∑ j, star (a j) * star S * S * a j))
