import Q7ClipOrient

/-! Dominance of the displacement-16 calculation. At the transition to
the stabilized regime the only change not already free is the destination
mask of the jump to -14. Its exact effect is nonpositive. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 30000000

def stepTest (a : Atm) (t : Fin 4) :=
  Join.value 2 a (some (12,t)) ≤ Join.value 1 a (some (12,t))

instance (a : Atm) (t : Fin 4) : Decidable (stepTest a t) := by
  unfold stepTest
  infer_instance

theorem step_blank : ∀ t : Fin 4, stepTest none t := by
  decide +kernel

theorem step_grid : ∀ (x : Fin 24) (s t : Fin 4), stepTest (some ((x.val:ℤ)-11,s)) t := by
  decide +kernel

theorem jump_zero (a : Atm) (t : Fin 4) :
    inc G join01 ⟨0,1⟩ ⟨0,2⟩ a (some (12,t)) ≤ 0 := by
  have finite (a : Atm) (h : stepTest a t) :
      inc G join01 ⟨0,1⟩ ⟨0,2⟩ a (some (12,t)) ≤ 0 := by
    rw [inc01_eq]
    apply div_nonpos_of_nonpos_of_nonneg
    · have equal : incInt01 ⟨0,1⟩ ⟨0,2⟩ a (some (12,t)) =
          Join.value 2 a (some (12,t)) - Join.value 1 a (some (12,t)) := by
        simp only [incInt01,raw,raw01_zero,Join.value]
        rfl
      rw [equal]
      exact_mod_cast (sub_nonpos.mpr h :
        Join.value 2 a (some (12,t)) - Join.value 1 a (some (12,t)) ≤ 0)
    · exact mul_nonneg den01_real_pos.le (by norm_num [joinDen01])
  rcases a with _|⟨x,s⟩
  · exact finite _ (step_blank _)
  by_cases below : x ≤ -12
  · rw [inc_low_left ⟨0,1⟩ ⟨0,2⟩ x s _ le_rfl (by simp only; omega)]
    exact finite _ (step_blank _)
  by_cases above : 12<x
  · rw [inc_high_left ⟨0,1⟩ ⟨0,2⟩ x s _ le_rfl (by simp only; omega)]
  let u : Fin 24 := ⟨(x+11).toNat, by omega⟩
  have hu : (u.val:ℤ)-11=x := by dsimp [u]; omega
  exact finite _ (by simpa only [hu] using step_grid u s t)

theorem jump_change (a : Atm) (t : Pt) (ht : -2 ≤ t.1) :
    inc G join01 ⟨-14,1⟩ ⟨-14,2⟩ a (some t) ≤ 0 := by
  by_cases h : -2 < t.1
  · rw [inc_high_right ⟨-14,1⟩ ⟨-14,2⟩ t.1 t.2 a le_rfl (by simp only; omega)]
  rw [← inc_shift 14]
  have e : shiftAtm01 14 (some t) = some (12,t.2) := by
    simp only [shiftAtm01,Option.map_some,Option.some.injEq,Prod.mk.injEq]
    exact ⟨by omega,trivial⟩
  rw [e]
  exact jump_zero _ _

end EdenQuad.Clip
#print axioms EdenQuad.Clip.step_grid
#print axioms EdenQuad.Clip.jump_change
