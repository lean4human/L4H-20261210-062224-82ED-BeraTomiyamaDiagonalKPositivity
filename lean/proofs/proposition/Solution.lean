-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.QuantumChannels.TomiyamaDiagonalKPositivity

open scoped BigOperators ComplexOrder MatrixOrder
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf
open D5.S3.Quantum.QuantumChannels.TomiyamaDiagonalKPositivity

private theorem kron_phi_eq_target (k d : ℕ) (α β : ℝ)
    (Y : Matrix (Fin k × Fin d) (Fin k × Fin d) ℂ) :
    MatrixMap.kron (LinearMap.id : MatrixMap (Fin k) (Fin k) ℂ) (phi d α β) Y =
      tomiyamaDiagonalAmplification k d α β Y := by
  classical
  apply Matrix.ext
  rintro ⟨a, i⟩ ⟨b, j⟩
  have hid (p r : Fin k) :
      (LinearMap.id : MatrixMap (Fin k) (Fin k) ℂ) (Matrix.single p r 1) a b =
        if p = a then if r = b then 1 else 0 else 0 := by
    simp only [LinearMap.id_apply, Matrix.single_apply, ite_and]
  rw [MatrixMap.kron_def]
  simp only [hid, ite_mul, one_mul, zero_mul]
  simp only [Finset.sum_ite_irrel, Finset.sum_const_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro d k hk hkd α β
  have h : KPositive k d (phi d α β) ↔
      (α, β) ∈ quadrilateral d k := result d k hk hkd α β
  change (∀ Y : Matrix (Fin k × Fin d) (Fin k × Fin d) ℂ,
      Y.PosSemidef →
        (MatrixMap.kron (LinearMap.id : MatrixMap (Fin k) (Fin k) ℂ) (phi d α β) Y).PosSemidef) ↔
    (α, β) ∈ quadrilateral d k at h
  simpa only [kron_phi_eq_target, quadrilateral] using h
