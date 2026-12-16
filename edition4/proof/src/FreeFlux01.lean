import FluxData01
import G01Facts

/-! Finite part of the cancellation of free centered fluxes, in integer scale. -/

namespace EdenForty
set_option autoImplicit false
set_option maxRecDepth 14000
set_option maxHeartbeats 90000000

/-- The free output is centered at 0 and the other atom is centered at d. -/
def freeFluxInt01 (d : ℤ) (s t : Fin 4) : ℤ :=
  score01 (free01 t) (fun p ↦ fluxInt01 (some (d,s)) (some p))

theorem freeFluxInt01_checked (k : Fin 68) (s t : Fin 4) :
    freeFluxInt01 k.val s t + freeFluxInt01 (-(k.val : ℤ)) t s = 0 := by
  revert k s t
  decide +kernel

theorem freeFluxInt01_close (d : ℤ) (s t : Fin 4) (lo : -68 < d) (hi : d < 68) :
    freeFluxInt01 d s t + freeFluxInt01 (-d) t s = 0 := by
  by_cases h : 0 ≤ d
  · let k : Fin 68 := ⟨d.toNat, by omega⟩
    have hk : (k.val : ℤ) = d := by dsimp [k]; omega
    simpa only [hk] using freeFluxInt01_checked k s t
  · let k : Fin 68 := ⟨(-d).toNat, by omega⟩
    have hk : (k.val : ℤ) = -d := by dsimp [k]; omega
    rw [add_comm]
    simpa only [hk, neg_neg] using freeFluxInt01_checked k t s

end EdenForty

#print axioms EdenForty.freeFluxInt01_checked
#print axioms EdenForty.freeFluxInt01_close
