import Mathlib

open Function
open scoped BigOperators

abbrev tsukamotoPeriodicPoints {X : Type} [TopologicalSpace X]
    (T : X ≃ₜ X) (p : ℕ) : Type :=
  {x : X // (T : X → X)^[p] x = x}

/-- Barycentric coordinates for the join of n + 1 copies of Fin p. -/
abbrev tsukamotoJoinModel (p n : ℕ) : Type :=
  {w : Fin (n + 1) → Fin p → ℝ //
    (∀ i j, 0 ≤ w i j) ∧
    (∑ i, ∑ j, w i j) = 1 ∧
    ∀ i j k, j ≠ k → w i j = 0 ∨ w i k = 0}

def tsukamotoCyclicSuccessor {p : ℕ} (j : Fin p) : Fin p :=
  ⟨(j.val + 1) % p, Nat.mod_lt _ (Nat.zero_lt_of_lt j.isLt)⟩

/-- Equivariance identifies the coordinate at j with the coordinate at its
cyclic successor after applying the generator. -/
def tsukamotoHasEquivariantMap {X : Type} [TopologicalSpace X]
    (T : X ≃ₜ X) (p n : ℕ) : Prop :=
  ∃ f : tsukamotoPeriodicPoints T p → tsukamotoJoinModel p n,
    Continuous f ∧
    ∀ x y : tsukamotoPeriodicPoints T p, y.val = T x.val →
      ∀ i j, (f y).val i (tsukamotoCyclicSuccessor j) = (f x).val i j

/-- The index is at least C times p exactly when every join model of
dimension strictly below C times p admits no equivariant continuous map
from the periodic point space. -/
def wishpool_target_prop : Prop :=
  ∃ (X : Type) (metric : MetricSpace X),
    letI := metric
    CompactSpace X ∧
      ∃ T : X ≃ₜ X,
        (∀ x : X, T x ≠ x) ∧
        ∃ (C : ℝ) (p₀ : ℕ), 0 < C ∧
          ∀ p : ℕ, Nat.Prime p → p₀ ≤ p →
            ∀ n : ℕ, (n : ℝ) < C * (p : ℝ) →
              ¬ tsukamotoHasEquivariantMap T p n
