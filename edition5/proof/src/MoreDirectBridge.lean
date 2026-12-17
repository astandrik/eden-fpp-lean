import MoreFastBridge
import MoreDirectDefs
namespace Accelerate897
open Arithmetic897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 50000
set_option exponentiation.threshold 512


theorem row_lookup (idx : List Int) (A : List (List Int)) (f : Signal) (i : Int) :
    applyRow idx (A.map (rowFold idx)) f i = lin A idx f i := by
  rw [← sparse_eq]
  have aux (xs : List (List Int)) (n : Nat) :
      ((xs.map (rowFold idx)).getD n (fun _ => 0)) f =
      rowFold idx (xs.getD n []) f := by
    induction xs generalizing n with
    | nil =>
      cases n <;> simp [rowFold]
    | cons x xs ih =>
      cases n with
      | zero => rfl
      | succ n =>
        simpa only [List.getD_eq_getElem?_getD, List.map_cons,
          List.getElem?_cons_succ] using ih n
  exact aux A (idx.idxOf i)

private theorem sameK_0 :
    compiledK 0 = (K 0).map (rowFold sites) := by rfl
private theorem sameK_1 :
    compiledK 1 = (K 1).map (rowFold sites) := by rfl
private theorem sameK_2 :
    compiledK 2 = (K 2).map (rowFold sites) := by rfl
private theorem sameK_3 :
    compiledK 3 = (K 3).map (rowFold sites) := by rfl
private theorem sameK_4 :
    compiledK 4 = (K 4).map (rowFold sites) := by rfl
private theorem sameK_5 :
    compiledK 5 = (K 5).map (rowFold sites) := by rfl
private theorem sameK_6 :
    compiledK 6 = (K 6).map (rowFold sites) := by rfl
private theorem sameK_7 :
    compiledK 7 = (K 7).map (rowFold sites) := by rfl

theorem compiledK_ok (u : Nat) :
    compiledK u = (K u).map (rowFold sites) := by
  match u with
  | 0 => exact sameK_0
  | 1 => exact sameK_1
  | 2 => exact sameK_2
  | 3 => exact sameK_3
  | 4 => exact sameK_4
  | 5 => exact sameK_5
  | 6 => exact sameK_6
  | 7 => exact sameK_7
  | _n+8 => rfl

theorem directK_eq : directK = rawK := by
  funext u f i
  unfold directK
  rw [compiledK_ok]
  exact row_lookup sites (K u) f i

#print axioms directK_eq

private theorem sameX_0 :
    compiledX 0 = (X 0).map (rowFold skew) := by rfl
private theorem sameX_1 :
    compiledX 1 = (X 1).map (rowFold skew) := by rfl
private theorem sameX_2 :
    compiledX 2 = (X 2).map (rowFold skew) := by rfl
private theorem sameX_3 :
    compiledX 3 = (X 3).map (rowFold skew) := by rfl
private theorem sameX_4 :
    compiledX 4 = (X 4).map (rowFold skew) := by rfl
private theorem sameX_5 :
    compiledX 5 = (X 5).map (rowFold skew) := by rfl
private theorem sameX_6 :
    compiledX 6 = (X 6).map (rowFold skew) := by rfl
private theorem sameX_7 :
    compiledX 7 = (X 7).map (rowFold skew) := by rfl

theorem compiledX_ok (u : Nat) :
    compiledX u = (X u).map (rowFold skew) := by
  match u with
  | 0 => exact sameX_0
  | 1 => exact sameX_1
  | 2 => exact sameX_2
  | 3 => exact sameX_3
  | 4 => exact sameX_4
  | 5 => exact sameX_5
  | 6 => exact sameX_6
  | 7 => exact sameX_7
  | _n+8 => rfl

theorem directX_eq : directX = rawX := by
  funext u f i
  unfold directX
  rw [compiledX_ok]
  exact row_lookup skew (X u) f i

#print axioms directX_eq

private theorem sameZ_0 :
    compiledZ 0 = (Z 0).map (rowFold raw) := by rfl
private theorem sameZ_1 :
    compiledZ 1 = (Z 1).map (rowFold raw) := by rfl
private theorem sameZ_2 :
    compiledZ 2 = (Z 2).map (rowFold raw) := by rfl
private theorem sameZ_3 :
    compiledZ 3 = (Z 3).map (rowFold raw) := by rfl
private theorem sameZ_4 :
    compiledZ 4 = (Z 4).map (rowFold raw) := by rfl
private theorem sameZ_5 :
    compiledZ 5 = (Z 5).map (rowFold raw) := by rfl
private theorem sameZ_6 :
    compiledZ 6 = (Z 6).map (rowFold raw) := by rfl
private theorem sameZ_7 :
    compiledZ 7 = (Z 7).map (rowFold raw) := by rfl

theorem compiledZ_ok (u : Nat) :
    compiledZ u = (Z u).map (rowFold raw) := by
  match u with
  | 0 => exact sameZ_0
  | 1 => exact sameZ_1
  | 2 => exact sameZ_2
  | 3 => exact sameZ_3
  | 4 => exact sameZ_4
  | 5 => exact sameZ_5
  | 6 => exact sameZ_6
  | 7 => exact sameZ_7
  | _n+8 => rfl

theorem directZ_eq : directZ = rawZ := by
  funext u f i
  unfold directZ
  rw [compiledZ_ok]
  exact row_lookup raw (Z u) f i

#print axioms directZ_eq


theorem stepK_eq : stepK = kernel := by
  funext f i
  have cases3 : i % 3 = 0 ∨ i % 3 = 1 ∨ i % 3 = 2 := by omega
  unfold kernel stepK
  rcases cases3 with h|h|h <;> simp only [h] <;> rfl

#print axioms stepK_eq

theorem batchRow_eq : batchRow = batch := by
  unfold batchRow
  rw [directK_eq, directX_eq, directZ_eq]
  rfl

#print axioms batchRow_eq

theorem slabRow_eq : slabRow = slab := by
  unfold slabRow
  rw [directK_eq, directX_eq, directZ_eq]
  rfl

#print axioms slabRow_eq

theorem batchCoil_eq : batchCoil = batch := by
  unfold batchCoil
  rw [stepK_eq]
  rfl

#print axioms batchCoil_eq

theorem slabCoil_eq : slabCoil = slab := by
  unfold slabCoil
  rw [stepK_eq]
  rfl

#print axioms slabCoil_eq

theorem batchDirect_eq : batchDirect = batch := by
  unfold batchDirect
  rw [directK_eq, directX_eq, directZ_eq, stepK_eq]
  rfl

#print axioms batchDirect_eq

theorem slabDirect_eq : slabDirect = slab := by
  unfold slabDirect
  rw [directK_eq, directX_eq, directZ_eq, stepK_eq]
  rfl

#print axioms slabDirect_eq

theorem batchDirectCut_eq : batchDirectCut = batch := by
  unfold batchDirectCut
  rw [cut_eq, directK_eq, directX_eq, directZ_eq, stepK_eq]
  rfl

#print axioms batchDirectCut_eq

theorem slabDirectCut_eq : slabDirectCut = slab := by
  unfold slabDirectCut
  rw [cut_eq, directK_eq, directX_eq, directZ_eq, stepK_eq]
  rfl

#print axioms slabDirectCut_eq

theorem batchDirectShift_eq : batchDirectShift = batch := by
  unfold batchDirectShift
  rw [directK_eq, directX_eq, directZ_eq, stepK_eq, shiftMul_eq]
  rfl

#print axioms batchDirectShift_eq

theorem slabDirectShift_eq : slabDirectShift = slab := by
  unfold slabDirectShift
  rw [directK_eq, directX_eq, directZ_eq, stepK_eq, shiftMul_eq]
  rfl

#print axioms slabDirectShift_eq

theorem batchDirectAll_eq : batchDirectAll = batch := by
  unfold batchDirectAll
  rw [cut_eq, directK_eq, directX_eq, directZ_eq, stepK_eq, shiftMul_eq]
  rfl

#print axioms batchDirectAll_eq

theorem slabDirectAll_eq : slabDirectAll = slab := by
  unfold slabDirectAll
  rw [cut_eq, directK_eq, directX_eq, directZ_eq, stepK_eq, shiftMul_eq]
  rfl

#print axioms slabDirectAll_eq

end Accelerate897
