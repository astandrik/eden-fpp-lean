import MoreZPacket
import MoreZChecked
import MoreMemoFactoredProof

/- All integer words are checked against the original upper certificate.
   No branch assumes a claimed answer, graph, positivity or timing result. -/
namespace Tail897
open Arithmetic897 Accelerate897 Memo897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem shift_law {d : Nat} (hd : d < 21) {j : Int} (lo : -21 ≤ j) (hi : j ≤ 32) :
    projection (j + 3*(d:Int)) =
      (projection j <<< tick d) + physical j * offsetZ d := by
  have h := List.all_eq_true.mp checkedShifts d (List.mem_range.mpr hd)
  unfold goodShift at h
  have k : (j+21).toNat < 54 := by omega
  have e : asInt (j+21).toNat = j := by unfold asInt; omega
  have t := List.all_eq_true.mp h _ (List.mem_range.mpr k)
  change (projection (asInt (j+21).toNat + 3*(d:Int)) ==
    (projection (asInt (j+21).toNat) <<< tick d) +
      physical (asInt (j+21).toNat) * offsetZ d) = true at t
  rw [e] at t
  exact eq_of_beq t

theorem record_ok {v : Nat} (hv : v < 8) {i : Int} (lo : -21 ≤ i) (hi : i ≤ 32) :
    goodLine v i (rowsZ v (i+21).toNat) = true := by
  have a := checkedAll v hv
  unfold goodBank at a
  have k : (i+21).toNat < 54 := by omega
  have e : asInt (i+21).toNat = i := by unfold asInt; omega
  have r := List.all_eq_true.mp a _ (List.mem_range.mpr k)
  change goodLine v (asInt (i+21).toNat) (rowsZ v (i+21).toNat) = true at r
  rwa [e] at r

theorem projected (d u : Nat) (j : Int) (hi : j ≤ 32) (enter : 21 ≤ j+3*(d:Int)) :
    hitK d u (j+3*(d:Int)) = projection (j+3*(d:Int)) := by
  rw [hitK,cut_at,if_pos (by omega),cacheK_local]
  exact site_high u cacheP _ enter

theorem shift_sum (xs : List (Int × Int)) {d g : Nat} (u : Nat)
    (hd : d < 21) (hg : g ≤ d) (safe : xs.all (safeZ g) = true) :
    finiteRow xs (fun j => hitK d u (j+3*(d:Int))) =
      (finiteRow xs projection <<< tick d) + finiteRow xs physical * offsetZ d := by
  induction xs with
  | nil => simp [finiteRow,Int.shiftLeft_eq]
  | cons p xs ih =>
    rw [List.all_cons,Bool.and_eq_true] at safe
    simp only [finite_cons]
    rw [ih safe.2]
    have row := safe.1
    unfold safeZ at row
    rw [Bool.or_eq_true] at row
    rcases row with hz|hs
    · have z : p.2 = 0 := eq_of_beq hz
      simp [z]
    · have bounds : -21 ≤ p.1 ∧ p.1 ≤ 32 ∧ 21 ≤ p.1 + 3*(g:Int) :=
        of_decide_eq_true hs
      rw [projected d u p.1 bounds.2.1 (by omega),shift_law hd bounds.1 bounds.2.1]
      simp only [Int.shiftLeft_eq]
      ring

theorem line_eq {d u v : Nat} {i : Int} {item : Item}
    (hd : d < 21) (hg : item.gate ≤ d) (checked : goodLine v i item = true) :
    referenceZ d u v i = emit d item := by
  simp only [goodLine,Bool.and_eq_true,beq_iff_eq] at checked
  have row := shift_sum (colsZ v i) u hd hg checked.2
  have h : referenceZ d u v i =
      (directZ v projection i <<< tick d) + directZ v physical i * offsetZ d := by
    unfold referenceZ
    simp only [directZ_eq,rawZ,finite_lin]
    exact row
  rw [h,← checked.1.1,← checked.1.2]
  by_cases hm : item.mass = 0 <;> simp [emit,hm]

theorem tryZ_eq : tryZ = referenceZ := by
  funext d u v i
  unfold tryZ
  dsimp only
  split
  next pass =>
    obtain ⟨hd,hv,lo,hi,hg⟩ := pass
    exact (line_eq (u := u) hd hg (record_ok hv lo hi)).symm
  · rfl

theorem farZ_eq : farZ = referenceZ := by
  funext d u v i
  unfold farZ
  rw [tryZ_eq]
  split <;> rfl

theorem slabRows_eq : slabRows = slab := by
  unfold slabRows
  rw [tryZ_eq,rebuild]
  exact slabFactored_eq

theorem slabFar_eq : slabFar = slab := by
  unfold slabFar
  rw [farZ_eq,rebuild]
  exact slabFactored_eq

theorem batchRows_eq : batchRows = batch := congrArg gather slabRows_eq
theorem batchFar_eq : batchFar = batch := congrArg gather slabFar_eq

#print axioms shift_law
#print axioms tryZ_eq
#print axioms slabRows_eq
#print axioms slabFar_eq
#print axioms batchRows_eq
#print axioms batchFar_eq
end Tail897
