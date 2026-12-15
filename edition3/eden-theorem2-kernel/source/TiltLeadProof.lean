import TiltRows
import TiltLeaders
import GeoSites
import GeoLanes

namespace EdenMoment
open EdenWorld EdenUpper
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000

noncomputable def sites (i : State) := WideGeo.sites (word i.1.val) i.2.val

theorem flat : ∀ b ∈ sites seed, b.2 = 0 := WideGeo.flat_ok seedFlat

theorem first_bit (j : Fin 13448351) : (word j.val).testBit 24 = true := by
  have hj : j.val / 65536 < 206 := by omega
  have hi : j.val % 65536 < 65536 := Nat.mod_lt _ (by decide)
  have hc := allLed _ (Nat.zero_le _) hj
  unfold leaders at hc
  have e := congrArg (fun z ↦ WideGeo.item z (j.val%65536)) (eq_of_beq hc)
  rw [WideGeo.item_and, WideGeo.item_rep (by decide) hi] at e
  have r := congrArg (fun z : Nat ↦ z.testBit 24) e
  change (WideGeo.item (page (j.val / 65536)) (j.val%65536)).testBit 24 = true
  simpa only [Nat.testBit_and,Nat.testBit_two_pow,decide_true,Bool.and_true] using r

theorem leader : ∀ i, ∃ b ∈ sites i, b.1 = 0 := by
  intro i
  refine ⟨EdenBits.label 0, (EdenFive.mem_sites _ _).mpr ⟨0,by decide,?_,rfl⟩,rfl⟩
  have mark : (WideGeo.base (word i.1.val)).testBit 0 = true := by
    simpa [WideGeo.base,WideGeo.extract,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight] using
      first_bit i.1
  simp only [WideGeo.mask,Nat.testBit_or,mark,Bool.true_or]

end EdenMoment
#print axioms EdenMoment.flat
#print axioms EdenMoment.leader
#print axioms EdenMoment.seedMeanLe
