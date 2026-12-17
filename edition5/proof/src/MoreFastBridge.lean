import MoreFastDefs
import MorePackTools

namespace Accelerate897
open Arithmetic897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 50000
set_option exponentiation.threshold 512

theorem force_eq : force = unchanged := by
  funext f i
  cases i with
  | ofNat n => cases n <;> rfl
  | negSucc n => cases n <;> rfl

theorem cut_eq : cut = arrays := by
  funext lo n f i
  unfold cut
  rw [force_eq]
  exact (Packed897.picked lo n f i).symm

theorem sparse_eq : sparse = lin := by
  funext A idx f i
  have step :
      (fun (x : Int) (p : Int × Int) => if p.2 = 0 then x else x + p.2 * f p.1) =
      (fun (x : Int) (p : Int × Int) => x + p.2 * f p.1) := by
    funext x p
    by_cases hp : p.2 = 0 <;> simp [hp]
  unfold sparse lin
  rw [step]

theorem shiftMul_eq : shiftMul = ordinary := by
  have mul (a v : Int) (n : Nat) :
      (if a = 0 then (0:Int) else (a * v) <<< n) = (a <<< n) * v := by
    by_cases h : a = 0
    · simp [h, Int.shiftLeft_eq]
    rw [if_neg h, Int.shiftLeft_eq, Int.shiftLeft_eq]
    exact mul_right_comm a v _
  funext w l v
  unfold shiftMul ordinary poly
  rw [Packed897.tot_step, Packed897.tot_step, Finset.sum_mul]
  exact Finset.sum_congr rfl fun e _ => mul (w e) v _

theorem preserve : batchF arrays lin ordinary = batch := by
  rfl

theorem batchRefactor_eq : batchRefactor = batch := by
  unfold batchRefactor
  exact preserve

theorem slabRefactor_eq : slabRefactor = slab := by
  unfold slabRefactor
  rfl

#print axioms batchRefactor_eq
#print axioms slabRefactor_eq
theorem batchClip_eq : batchClip = batch := by
  unfold batchClip
  rw [cut_eq]
  exact preserve

theorem slabClip_eq : slabClip = slab := by
  unfold slabClip
  rw [cut_eq]
  rfl

#print axioms batchClip_eq
#print axioms slabClip_eq
theorem batchNZ_eq : batchNZ = batch := by
  unfold batchNZ
  rw [sparse_eq]
  exact preserve

theorem slabNZ_eq : slabNZ = slab := by
  unfold slabNZ
  rw [sparse_eq]
  rfl

#print axioms batchNZ_eq
#print axioms slabNZ_eq
theorem batchShift_eq : batchShift = batch := by
  unfold batchShift
  rw [shiftMul_eq]
  exact preserve

theorem slabShift_eq : slabShift = slab := by
  unfold slabShift
  rw [shiftMul_eq]
  rfl

#print axioms batchShift_eq
#print axioms slabShift_eq
theorem batchCutNZ_eq : batchCutNZ = batch := by
  unfold batchCutNZ
  rw [cut_eq, sparse_eq]
  exact preserve

theorem slabCutNZ_eq : slabCutNZ = slab := by
  unfold slabCutNZ
  rw [cut_eq, sparse_eq]
  rfl

#print axioms batchCutNZ_eq
#print axioms slabCutNZ_eq
theorem batchFast_eq : batchFast = batch := by
  unfold batchFast
  rw [cut_eq, sparse_eq, shiftMul_eq]
  exact preserve

theorem slabFast_eq : slabFast = slab := by
  unfold slabFast
  rw [cut_eq, sparse_eq, shiftMul_eq]
  rfl

#print axioms batchFast_eq
#print axioms slabFast_eq

end Accelerate897
