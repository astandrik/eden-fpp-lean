import MatrixPrice01
import ProjectionBound01
import Ends40

/-! All noncomputational implications for a two-mark signed-matrix certificate. -/
noncomputable section
namespace EdenForty
open Mixture Real MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 14000

def Encloses01 (d : ℕ) (A : ℕ → ℕ → ℤ) : Prop :=
  ∀ i < 3*(133+d), ∀ j < 399, 2 * |2^72 * matrixZ01 d i j - scaleZ01 * A i j| ≤ scaleZ01

def Passed01 (d : ℕ) : Prop :=
  ∃ A : ℕ → ℕ → ℤ, Encloses01 d A ∧ EdenPrice.Certified EdenPrice.g01 d A

theorem passed01_canonical (d : ℕ)
    (h : EdenPrice.Certified EdenPrice.g01 d (approxZ01 d)) : Passed01 d :=
  ⟨approxZ01 d, fun i _ j _ ↦ approxZ01_error d i j, h⟩

theorem plane40_of_passed01 (d : Fin 17) (h : Passed01 d.val) :
    Plane40 (d.val : ℤ) (1/1000799917193443) := by
  obtain ⟨A,hA,cert⟩ := h
  intro x y
  apply of_contracted01
  exact projected_bound01_of_matrix _ (by omega) _ _ A hA cert

theorem grid40_of_passed01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    Grid40 (1/1000799917193443) :=
  ⟨ends40 (by norm_num), fun d ↦ plane40_of_passed01 d (verified d)⟩

end EdenForty
#print axioms EdenForty.grid40_of_passed01
