import Mathlib

/-!
The extremal-gap definitions follow Formal Conjectures, Erdős Problem 959,
commit 9bc65daced6ad17f08f3fada894af359ce75c38b.
Copyright 2026 The Formal Conjectures Authors. Licensed under Apache-2.0.
-/

private def distanceGapPairs (n : ℕ) : Finset (Fin n × Fin n) :=
  (Finset.univ ×ˢ Finset.univ).filter fun ij => ij.1 < ij.2

private noncomputable def distanceGapValues {n : ℕ}
    (P : Fin n → EuclideanSpace ℝ (Fin 2)) : Finset ℝ := by
  classical
  exact (distanceGapPairs n).image fun ij => dist (P ij.1) (P ij.2)

private noncomputable def distanceGapFrequency {n : ℕ}
    (P : Fin n → EuclideanSpace ℝ (Fin 2)) (d : ℝ) : ℕ := by
  classical
  exact ((distanceGapPairs n).filter fun ij => dist (P ij.1) (P ij.2) = d).card

private noncomputable def distanceGap {n : ℕ}
    (P : Fin n → EuclideanSpace ℝ (Fin 2)) : ℕ := by
  classical
  exact (distanceGapValues P).sup fun d =>
    distanceGapFrequency P d - ((distanceGapValues P).erase d).sup (distanceGapFrequency P)

private def attainableDistanceGap (n g : ℕ) : Prop :=
  ∃ P : Fin n → EuclideanSpace ℝ (Fin 2),
    Function.Injective P ∧ 2 ≤ (distanceGapValues P).card ∧ distanceGap P = g

private noncomputable def extremalDistanceGap (n : ℕ) : ℕ := by
  classical
  exact Nat.findGreatest (attainableDistanceGap n) (Nat.choose n 2)

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    (n : ℝ) ^ (1 + c / Real.log (Real.log (n : ℝ))) ≤ (extremalDistanceGap n : ℝ)
