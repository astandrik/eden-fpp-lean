import Q7SepRead
import Q7SMask

/-! Closed-form row masks cover both alternatives when the donor is shared. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

theorem bit_on {v n i j : ℕ} (hi : i<n) (hj : j < 256)
    (hv : v < 2^256) (on : v.testBit j = true) :
    (rep 256 v n).testBit (256*i+j) = true :=
  (rep_bit (by decide) hv hi hj).trans on

theorem run_set {a b q : ℕ} (ha : a ≤ q) (hb : q < b) :
    (EdenSeven.digitMark a b).testBit (256*(23+q)+255) = true := by
  unfold EdenSeven.digitMark EdenSeven.span
  rw [Nat.testBit_shiftLeft,decide_eq_true (by omega :
    256*(23+q)+255≥256*(23+a)), Bool.true_and,
    show 256*(23+q)+255-256*(23+a) = 256*(q-a)+255 by omega]
  exact bit_on (n := b-a) (v:=1 <<< 255) (by omega) (by decide) (by decide) (by decide)

theorem run_size {a b : ℕ} (hb : b ≤ 108) (ha : a ≤ 108) :
    EdenSeven.digitMark a b < 2^(256*154) := by
  have c : (1:ℕ) <<< 255 < 2^256 := by decide
  change rep 256 (1 <<< 255) (b-a) <<< (256*(23+a)) < _
  rw [rep_eq (by decide) c,Nat.shiftLeft_eq]
  apply lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right (place_size _ _ _ c)
    (Nat.pow_pos (by decide)))
  rw [← pow_add]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem run_union {a b c d q : ℕ}
    (inSpan : (a ≤ q ∧ q < b) ∨ (c ≤ q ∧ q < d)) :
    (EdenSeven.digitMark a b ||| EdenSeven.digitMark c d).testBit (256*(23+q)+255) = true := by
  rw [Nat.testBit_or,Bool.or_eq_true]
  exact inSpan.imp (fun h ↦ run_set h.1 h.2) (fun h ↦ run_set h.1 h.2)

theorem raster_bit {d m t : ℕ} {u : Bool} {z : ℤ} (hd : d ≤ 16) (h : admiss (left d m) u t z) :
    (EdenSeven.raster d m u t).testBit (256*(23+(z+54).toNat)+255) = true := by
  let q := (z+54).toNat
  let j := t%104/4
  let s := 54-d+(j-12)
  have modeBound : mode t ≤ 3 := by unfold mode; omega
  have gateMask : (gate t z).m = mode t := rfl
  have offEq : offset t = (j:ℤ)-12 := rfl
  have strongEq :
      ((mode t==0 || 10≤j || (mode t==3 && 9≤j)) = true) ↔ nearStrong t := by
    simp only [Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,nearStrong,offEq]
    omega
  obtain ⟨low,high,tail,bnd,ok⟩ := h
  change -(d:ℤ)-38 ≤ z at low
  change m ≤ 3 at bnd
  have rangeQ : 16-d ≤ q ∧ q < 108 := by dsimp only [q]; omega
  have far : ¬(j=25 ∧ mode t≠0) := by
    rintro ⟨e,ne⟩
    exact ne (tail (by omega))
  have eq : (gate t z).h - (left d m).h = (q:ℤ) - s := by
    dsimp only [gate,left,q,s]
    omega
  unfold EdenSeven.raster
  dsimp only
  rw [show t/104%4=mode t from rfl,show t%104/4=j from rfl,
    show 54-d+(j-12)=s from rfl]
  simp only [Bool.and_eq_true,bne_iff_ne,beq_iff_eq,decide_eq_true_eq,
    Bool.or_eq_true] at strongEq ⊢
  by_cases f : u=true ∧ m≠3
  · rw [if_pos (show u=true ∧ (left d m).m≠3 from f)] at ok
    rw [if_pos f]
    rw [if_pos (strongEq.mpr ok.1)]
    have own := ok.2
    unfold Row.owns at own
    split <;> apply run_union <;> omega
  rw [if_neg (show ¬(u=true ∧ (left d m).m≠3) from f)] at ok
  rw [if_neg f]
  rw [if_neg far]
  have start : (if u=true then s-1 else 16-d) ≤ q := by
    split
    · have := ok.1 (by assumption)
      omega
    exact rangeQ.1
  by_cases strong : nearStrong t
  · rw [if_pos (strongEq.mpr strong)]
    exact run_set start rangeQ.2
  rw [if_neg (mt strongEq.mp strong)]
  have own := ok.2.resolve_left strong
  by_cases rear : mode t = 3
  · rw [if_pos rear] at own ⊢
    exact run_set start (by omega)
  rw [if_neg rear] at own ⊢
  unfold Row.owns at own
  dsimp only [left] at own eq
  split <;> apply run_union <;> omega


theorem raster_size (d m t : ℕ) (u : Bool) :
    EdenSeven.raster d m u t < 2^(256*154) := by
  unfold EdenSeven.raster
  dsimp only
  have e : t%104/4 ≤ 25 := by omega
  have f : t/104%4 ≤ 3 := by omega
  split_ifs
  all_goals first
    | exact Nat.pow_pos (by decide)
    | exact run_size (by omega) (by omega)
    | exact Nat.or_lt_two_pow (run_size (by omega) (by omega)) (run_size (by omega) (by omega))

theorem pack_eq (w n : ℕ) (f : ℕ → ℕ) :
    EdenSeven.pack w ((List.range n).map f) = Carry.packed (2^w) n f := by
  induction n generalizing f with
  | zero => simp [EdenSeven.pack,Carry.packed]
  | succ n ih =>
    rw [List.range_succ_eq_map,List.map_cons,List.map_map,EdenSeven.pack,ih,
      Nat.shiftLeft_eq,Carry.first,mul_comm]
    rfl

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.raster_bit
#print axioms EdenQuad.GridFee.raster_size
#print axioms EdenQuad.GridFee.pack_eq
