import MoreFastBridge
import MoreSeriesDefs

namespace Accelerate897
open Arithmetic897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 50000
set_option exponentiation.threshold 512

theorem exactOrDivide_ok (l : Nat) (x q : Int) :
    exactOrDivide l x q = x / (((1:Int) <<< l) - 1) := by
  unfold exactOrDivide
  split
  · next h =>
      have pos : (1:Int) < 2^l := one_lt_pow₀ (by decide) h.1.ne'
      have hn : ((1:Int) <<< l)-1 ≠ 0 := by
        rw [Int.shiftLeft_eq, one_mul]
        omega
      have hq : q * (((1:Int) <<< l)-1) = x := by
        rw [Int.shiftLeft_eq,one_mul,mul_sub,mul_one,← Int.shiftLeft_eq]
        exact h.2
      exact (Int.mul_ediv_cancel q hn).symm.trans (congrArg (fun z => z / (((1:Int) <<< l)-1)) hq)
  · rfl

theorem fastSeries_eq : fastSeries = series := by
  funext l v a
  simp only [fastSeries, exactOrDivide_ok, series]

theorem placeNext (w x n : Nat) (h : x < 2^w) :
    place w x (n+1) = place w x n * 2^w + x := by
  rw [place, Nat.or_comm, ← Nat.shiftLeft_add_eq_or_of_lt h, Nat.shiftLeft_eq]

theorem placeAppend (w x a b : Nat) (h : x < 2^w) :
    place w x (a+b) = place w x a * 2^(w*b) + place w x b := by
  induction b with
  | zero => simp [place]
  | succ b ih =>
    rw [Nat.add_succ, placeNext w x _ h, placeNext w x b h, ih, Nat.mul_succ, pow_add]
    ring

theorem placeGrid (w x m n : Nat) (h : x < 2^w) :
    place (w*m) (place w x m) n = place w x (m*n) := by
  induction n with
  | zero => simp [place]
  | succ n ih =>
    rw [placeNext _ _ _ (Packed897.place_size w x m h), ih, Nat.mul_succ, placeAppend w x _ _ h]

theorem flag448_eq (n : Nat) :
    flag448 n = place 448 (1 <<< 447) n := by
  have h : (1:Nat) <<< 447 < 2^448 := by decide
  have aux : place 448 (1 <<< 447) n * (2^448-1) + (1 <<< 447) =
      (1:Nat) <<< (448*n+447) := by
    induction n with
    | zero => simp [place]
    | succ n ih =>
      rw [placeNext 448 _ n h]
      calc
        _ = (place 448 (1 <<< 447) n * (2^448-1) + (1 <<< 447)) * 2^448 := by
          generalize place 448 (1 <<< 447) n = x
          norm_num [Nat.shiftLeft_eq]
          ring
        _ = _ := by
          rw [ih]
          simp only [Nat.shiftLeft_eq, one_mul]
          rw [← pow_add]
          congr 1
  rw [flag448, ← aux, Nat.add_sub_cancel, Nat.mul_div_cancel _ (by decide)]

theorem maskFast_eq : maskFast = stripe := by
  funext d
  unfold maskFast stripe
  rewrite [flag448_eq, placeGrid _ _ _ _ (by decide)]
  rfl

#print axioms fastSeries_eq
#print axioms maskFast_eq

theorem slabGeom_eq : slabGeom = slab := by
  unfold slabGeom
  rewrite [fastSeries_eq]
  rfl
#print axioms slabGeom_eq

theorem batchGeom_eq : batchGeom = batch := by
  unfold batchGeom
  rewrite [fastSeries_eq]
  rfl
#print axioms batchGeom_eq

theorem slabMask_eq : slabMask = slab := by
  unfold slabMask
  rewrite [maskFast_eq]
  rfl
#print axioms slabMask_eq

theorem batchMask_eq : batchMask = batch := by
  unfold batchMask
  rewrite [maskFast_eq]
  rfl
#print axioms batchMask_eq

theorem slabQuot_eq : slabQuot = slab := by
  unfold slabQuot
  rewrite [fastSeries_eq, maskFast_eq]
  rfl
#print axioms slabQuot_eq

theorem batchQuot_eq : batchQuot = batch := by
  unfold batchQuot
  rewrite [fastSeries_eq, maskFast_eq]
  rfl
#print axioms batchQuot_eq

theorem slabSparseQuot_eq : slabSparseQuot = slab := by
  unfold slabSparseQuot
  rewrite [sparse_eq, fastSeries_eq, maskFast_eq]
  rfl
#print axioms slabSparseQuot_eq

theorem batchSparseQuot_eq : batchSparseQuot = batch := by
  unfold batchSparseQuot
  rewrite [sparse_eq, fastSeries_eq, maskFast_eq]
  rfl
#print axioms batchSparseQuot_eq

theorem slabShiftQuot_eq : slabShiftQuot = slab := by
  unfold slabShiftQuot
  rewrite [shiftMul_eq, fastSeries_eq, maskFast_eq]
  rfl
#print axioms slabShiftQuot_eq

theorem batchShiftQuot_eq : batchShiftQuot = batch := by
  unfold batchShiftQuot
  rewrite [shiftMul_eq, fastSeries_eq, maskFast_eq]
  rfl
#print axioms batchShiftQuot_eq

theorem slabQuick_eq : slabQuick = slab := by
  unfold slabQuick
  rewrite [cut_eq, shiftMul_eq, sparse_eq, fastSeries_eq, maskFast_eq]
  rfl
#print axioms slabQuick_eq

theorem batchQuick_eq : batchQuick = batch := by
  unfold batchQuick
  rewrite [cut_eq, shiftMul_eq, sparse_eq, fastSeries_eq, maskFast_eq]
  rfl
#print axioms batchQuick_eq

end Accelerate897
