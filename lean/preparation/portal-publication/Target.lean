import Mathlib

def wishpool_target_prop : Prop := (
let Plane := EuclideanSpace ℝ (Fin 2)
let admissible : Finset Plane → Prop := fun A =>
  (∀ x ∈ A, ∀ y ∈ A, x ≠ y → 1 ≤ dist x y) ∧
  (∀ x ∈ A, ∀ y ∈ A, ∀ u ∈ A, ∀ v ∈ A,
    x ≠ y → u ≠ v → dist x y ≠ dist u v →
      1 ≤ |dist x y - dist u v|)
∃ C : ℝ, 0 < C ∧ ∃ N : ℕ, ∀ A : Finset Plane,
  N ≤ A.card → admissible A →
    C * (A.card : ℝ) < Metric.diam (A : Set Plane)
)
