import Mathlib.Analysis.Complex.Order
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

open Matrix
open scoped ComplexOrder

private def cliffordIsoGraph {d : ℕ} (O : Matrix (Fin 3) (Fin 3) (ZMod d)) :
    Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d)) :=
  LinearMap.range ((Matrix.mulVecLin O).prod LinearMap.id)

private noncomputable def cliffordIsoOrthogonal (d : ℕ) [NeZero d] :
    Finset (Matrix (Fin 3) (Fin 3) (ZMod d)) := by
  classical
  exact Finset.univ.filter (fun O =>
    (∀ x : Fin 3 → ZMod d, (O *ᵥ x) ⬝ᵥ (O *ᵥ x) = x ⬝ᵥ x) ∧
      O *ᵥ (fun _ => 1) = (fun _ => 1))

private noncomputable def cliffordIsoGraphs (d : ℕ) [NeZero d] :
    Finset (Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) := by
  classical
  exact (cliffordIsoOrthogonal d).image cliffordIsoGraph

private noncomputable def cliffordIsoTensor (d n : ℕ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) :
    Matrix (Fin 3 → Fin n → ZMod d) (Fin 3 → Fin n → ZMod d) ℂ := by
  classical
  exact fun X Y => ∏ j, if ((fun k => X k j), (fun k => Y k j)) ∈ T then 1 else 0

private def cliffordIsoStateCube {d n : ℕ} (Psi : (Fin n → ZMod d) → ℂ) :
    Matrix (Fin 3 → Fin n → ZMod d) (Fin 3 → Fin n → ZMod d) ℂ :=
  fun X Y => ∏ k, Psi (X k) * star (Psi (Y k))

private noncomputable def cliffordIsoExpectation (d n : ℕ) [NeZero d]
    (Psi : (Fin n → ZMod d) → ℂ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) : ℂ :=
  (cliffordIsoTensor d n T * cliffordIsoStateCube Psi).trace

private noncomputable def cliffordIsoAggregate (d n : ℕ) [NeZero d]
    (Psi : (Fin n → ZMod d) → ℂ) : ℂ := by
  classical
  exact ∑ T ∈ cliffordIsoGraphs d, cliffordIsoExpectation d n Psi T

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [Fact d.Prime], d ≠ 2 →
    ∀ (n : ℕ), 0 < n → ∀ (Psi : (Fin n → ZMod d) → ℂ),
      ∑ x, ‖Psi x‖ ^ 2 = 1 → (6 : ℂ) ≤ cliffordIsoAggregate d n Psi
