import Finite40
import Integer01

/-! The two ends already pass on single atoms. No envelope is needed here. -/
namespace EdenForty
open Mixture
set_option autoImplicit false
set_option maxHeartbeats 30000000
set_option maxRecDepth 18000

theorem rim40 : edgeInt01 0 none none ≤ 0 ∧
    ∀ (z : Fin 123) (t : Fin 4),
      edgeInt01 0 (some ((z.val : ℤ) - 60,t)) none ≤ 0 := by decide +kernel

theorem ends40_neg (x : Atm) : edge01 0 x none ≤ 0 := by
  have e : edge01 0 none none ≤ 0 := by
    rw [edge01_eq]
    exact div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast rim40.1) fd01_pos.le
  rcases x with _ | ⟨z,t⟩
  · exact e
  by_cases hl : z ≤ 0-61
  · rwa [edge01_low_left61 0 z t none hl]
  by_cases hr : 0+63 ≤ z
  · rw [edge01_high_left63 0 z t none hr]
  let i : Fin 123 := ⟨(z+60).toNat, by omega⟩
  have a := rim40.2 i t
  rw [show (i.val : ℤ)-60 = z by unfold i; dsimp; omega] at a
  rw [edge01_eq]
  exact div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast a) fd01_pos.le

theorem ends40 {η : ℝ} (hη : 0 ≤ η) : Ends40 η := by
  intro p
  apply le_trans _ hη
  unfold endPrice01
  rcases boxView01 p with _ | ⟨i,a⟩
  · exact ends40_neg none
  change act (g01 i a) (fun x ↦ edge01 0 x none) ≤ 0
  exact (act_mono _ (growth01.positive i a) (g := fun _ ↦ 0)
    (fun q ↦ ends40_neg (some q))).trans (act_const growth01 i a 0).le

end EdenForty
#print axioms EdenForty.rim40
#print axioms EdenForty.ends40
