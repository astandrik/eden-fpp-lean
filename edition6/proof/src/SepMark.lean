import SepRead
import S6Mask

/-! Closed-form row masks cover both alternatives when the donor is shared. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

theorem bit_on {v n i j : ℕ} (hi : i<n) (hj : j < 160)
    (hv : v < 2^160) (on : v.testBit j = true) :
    (rep 160 v n).testBit (160*i+j) = true :=
  (rep_bit (by decide) hv hi hj).trans on

theorem run_set {a b q : ℕ} (ha : a ≤ q) (hb : q < b) :
    (EdenSix.digitMark a b).testBit (160*(23+q)+159) = true := by
  unfold EdenSix.digitMark EdenSix.span
  rw [Nat.testBit_shiftLeft,decide_eq_true (by omega :
    160*(23+q)+159≥160*(23+a)), Bool.true_and,
    show 160*(23+q)+159-160*(23+a) = 160*(q-a)+159 by omega]
  exact bit_on (n := b-a) (v:=1 <<< 159) (by omega) (by decide) (by decide) (by decide)

theorem run_size {a b : ℕ} (hb : b ≤ 108) (ha : a ≤ 108) :
    EdenSix.digitMark a b < 2^(160*154) := by
  have c : (1:ℕ) <<< 159 < 2^160 := by decide
  change rep 160 (1 <<< 159) (b-a) <<< (160*(23+a)) < _
  rw [rep_eq (by decide) c,Nat.shiftLeft_eq]
  apply lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right (place_size _ _ _ c)
    (Nat.pow_pos (by decide)))
  rw [← pow_add]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem raster_bit {d m t : ℕ} {u : Bool} {z : ℤ} (hd : d ≤ 16) (h : admiss (left d m) u t z) :
    (EdenSix.raster d m u t).testBit (160*(23+(z+54).toNat)+159) = true := by
  unfold EdenSix.raster
  unfold admiss left Row.owns gate mode offset at h
  dsimp only at h ⊢
  have ht : t/104%3 < 3 := by omega
  cases u
  · simp only [Bool.false_eq_true,if_false,Bool.and_eq_true,bne_iff_ne,beq_iff_eq,
      Bool.or_eq_true,decide_eq_true_eq] at h ⊢
    rw [if_neg (by omega)]
    split
    · exact run_set (by omega) (by omega)
    next s =>
      rw [Nat.testBit_or,Bool.or_eq_true]
      by_cases a : (z+54).toNat=54-d
      · exact Or.inr (run_set (by omega) (by omega))
      exact Or.inl (run_set (by omega) (by omega))
  simp only [if_true,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at h ⊢
  rw [if_pos (by omega),Nat.testBit_or,Bool.or_eq_true]
  by_cases a : (z+54).toNat=54-d+(t%104/4-12)
  · exact Or.inl (run_set (by omega) (by omega))
  exact Or.inr (run_set (by omega) (by omega))

theorem raster_size (d m t : ℕ) (u : Bool) :
    EdenSix.raster d m u t < 2^(160*154) := by
  unfold EdenSix.raster
  dsimp only
  have e : t%104/4 ≤ 25 := by omega
  have f : t/104%3 ≤ 2 := by omega
  split_ifs
  all_goals first
    | exact Nat.pow_pos (by decide)
    | exact run_size (by omega) (by omega)
    | exact Nat.or_lt_two_pow (run_size (by omega) (by omega)) (run_size (by omega) (by omega))

theorem pack_eq (w n : ℕ) (f : ℕ → ℕ) :
    EdenSix.pack w ((List.range n).map f) = Carry.packed (2^w) n f := by
  induction n generalizing f with
  | zero => simp [EdenSix.pack,Carry.packed]
  | succ n ih =>
    rw [List.range_succ_eq_map,List.map_cons,List.map_map,EdenSix.pack,ih,
      Nat.shiftLeft_eq,Carry.first,mul_comm]
    rfl

end EdenTri.GridFee
#print axioms EdenTri.GridFee.raster_bit
#print axioms EdenTri.GridFee.raster_size
#print axioms EdenTri.GridFee.pack_eq
