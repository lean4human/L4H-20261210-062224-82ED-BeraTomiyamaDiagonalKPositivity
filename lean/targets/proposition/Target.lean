import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

/-- The diagonal perturbation of the Tomiyama map on complex matrices. -/
noncomputable def tomiyamaDiagonalPhi (d : ℕ) (α β : ℝ)
    (X : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  ((1 - α - β : ℝ) : ℂ) • X +
    ((α / (d : ℝ) : ℝ) : ℂ) •
      (Matrix.trace X • (1 : Matrix (Fin d) (Fin d) ℂ)) +
    (β : ℂ) • Matrix.diagonal (fun i => X i i)

/-- Apply the map to each block, summing over the matrix-unit basis. -/
noncomputable def tomiyamaDiagonalAmplification (k d : ℕ) (α β : ℝ)
    (Y : Matrix (Fin k × Fin d) (Fin k × Fin d) ℂ) :
    Matrix (Fin k × Fin d) (Fin k × Fin d) ℂ :=
  fun p q => ∑ l : Fin d, ∑ m : Fin d,
    tomiyamaDiagonalPhi d α β (Matrix.single l m 1) p.2 q.2 * Y (p.1, l) (q.1, m)

/-- Bera, Bhattacharya and Chruściński, Conjecture 2.4 for 2 ≤ k ≤ d. -/
def wishpool_target_prop : Prop :=
  ∀ d k : ℕ, 2 ≤ k → k ≤ d → ∀ α β : ℝ,
    (∀ Y : Matrix (Fin k × Fin d) (Fin k × Fin d) ℂ,
      Y.PosSemidef → (tomiyamaDiagonalAmplification k d α β Y).PosSemidef) ↔
    (α, β) ∈ convexHull ℝ
      {(0, 0), (0, (d : ℝ) / ((d : ℝ) - 1)),
        ((d : ℝ) / ((d : ℝ) - 1), -1 / ((d : ℝ) - 1)),
        ((k : ℝ) * (d : ℝ) / ((k : ℝ) * (d : ℝ) - 1), 0)}
