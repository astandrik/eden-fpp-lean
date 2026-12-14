import ReadClip
import ReadMirror
import Grid

/-! Bulk evaluation of the grouped cap, including the last level and padding.
All addresses are most-significant digit first. -/
namespace EdenStencil
open EdenBaseFast
open EdenReads (clip clipAddr thin)

private theorem child_le {k : Nat} (hk : k < 5) : cut (k+1)+1 ≤ cut k+1 := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl <;> decide

private theorem pack_clip (B C w m n : Nat) :
    packDigits C (fun j ↦ min (C-1) (n/B^(w-1-j)%B+m)) w = clipAddr B C w m n := by
  induction w generalizing n with
  | zero => rfl
  | succ w ih =>
    rw [packDigits,clipAddr,
      EdenReads.pack_congr _ _ _ (fun j ↦ min (C-1) (n/B/B^(w-1-j)%B+m))
        (fun j hj ↦ by
          rw [Nat.div_div_eq_div_mul,← Nat.pow_succ',
            show w+1-1-j = (w-1-j).succ by omega]),ih]
    simp [Nat.mul_comm]

private theorem clip_split (B C w m n : Nat) :
    clipAddr B C (w+1) m n =
      C^w * min (C-1) (n/B^w%B+m) + clipAddr B C w m n := by
  induction w generalizing n with
  | zero => simp [clipAddr]
  | succ w ih =>
    rw [clipAddr,ih,clipAddr,Nat.div_div_eq_div_mul,← Nat.pow_succ']
    ring

private theorem clip_mod (B C w m n : Nat) :
    clipAddr B C w m (n%B^w) = clipAddr B C w m n := by
  induction w generalizing n with
  | zero => rfl
  | succ w ih =>
    rw [clipAddr,clipAddr,Nat.pow_succ',Nat.mod_mod_of_dvd _ (Nat.dvd_mul_right _ _),
      Nat.mod_mul_right_div_self,ih]

private theorem clip_full {C m : Nat} (hC : 0 < C) (hm : C-1 ≤ m) (B w i : Nat) :
    clipAddr B C w m i = C^w-1 := by
  have aux (w i : Nat) : clipAddr B C w m i + 1 = C^w := by
    induction w generalizing i with
    | zero => rfl
    | succ w ih =>
      rw [clipAddr,min_eq_left (by omega),Nat.add_assoc,Nat.sub_add_cancel hC,
        ← Nat.mul_succ,Nat.succ_eq_add_one,ih,Nat.pow_succ']
  have := aux w i
  omega

def groupedAddr (k a i m t : Nat) :=
  let B := cut k+1
  let C := cut (k+1)+1
  C * clipAddr B C (6+k) m (a*stride k 0+i) + min (cut (k+1)) t

theorem groupedAddr_lt (k a i m t : Nat) :
    groupedAddr k a i m t < count (k+1) := by
  have u := Nat.mul_le_mul_left (cut (k+1)+1)
    (EdenReads.clipAddr_lt (B := cut k+1) (w := 6+k) (m := m) (i := a*stride k 0+i)
      (show 0 < cut (k+1)+1 by omega))
  rw [Nat.mul_succ] at u
  simp only [groupedAddr,count,show 6+(k+1) = (6+k).succ by omega,Nat.pow_succ']
  omega

theorem groupedAddr_cap (k a i m t : Nat) :
    encode (k+1) (fun j ↦ min (cut (k+1))
      (if j = 6+k then t else digit k (a*stride k 0+i) j + m)) =
    groupedAddr k a i m t := by
  rw [encode,show 6+(k+1) = (6+k).succ by omega,packDigits,if_pos rfl]
  let n := a*stride k 0+i
  have u : packDigits (cut (k+1)+1) (fun j ↦ min (cut (k+1))
      (if j = 6+k then t else digit k n j + m)) (6+k) =
      clipAddr (cut k+1) (cut (k+1)+1) (6+k) m n := by
    rw [← pack_clip]
    apply EdenReads.pack_congr
    intro j hj
    rw [if_neg (by omega),digit,stride,show 6+k-1 = 5+k by omega]
    rfl
  rw [u,Nat.mul_comm]
  rfl

theorem groupedAddr_parts {k a i : Nat} (ha : a ≤ cut k) (hi : i < stride k 0)
    (m t : Nat) :
    groupedAddr k a i m t =
      (cut (k+1)+1)^(5+k+1) * min (cut (k+1)) (a+m) +
      ((cut (k+1)+1) * clipAddr (cut k+1) (cut (k+1)+1) (5+k) m i + min (cut (k+1)) t) := by
  let B := cut k+1
  let C := cut (k+1)+1
  let w := 5+k
  have n : stride k 0 = B^w := rfl
  rw [n] at hi
  have pos : 0 < B^w := Nat.pow_pos (Nat.succ_pos _)
  change C * clipAddr B C (6+k) m (a*stride k 0+i) + _ = _
  rw [n,show 6+k = w+1 by unfold w; omega,Nat.mul_comm a,clip_split,Nat.mul_add_div pos,
    Nat.div_eq_of_lt hi,Nat.add_zero,Nat.mod_eq_of_lt (show a < B by unfold B; omega),
    ← clip_mod B C w m (B^w*a+i),Nat.mul_add_mod,Nat.mod_eq_of_lt hi]
  change C * (C^w * min (cut (k+1)) (a+m) + clipAddr B C w m i) + _ =
    C^(w+1) * min (cut (k+1)) (a+m) + (C * clipAddr B C w m i + _)
  rw [Nat.mul_add,← Nat.mul_assoc,Nat.pow_succ',Nat.add_assoc]

/-- At a fully saturated height only a single value of the next table is needed. -/
def groupedB (k a m t x : Nat) : Nat :=
  if k < 5 then
    let B := cut k+1
    let C := cut (k+1)+1
    let w := 5+k
    let high := C^(w+1) * min (cut (k+1)) (a+m)
    let low := min (cut (k+1)) t
    if cut (k+1) ≤ m then
      Wide.splat (stride k 0) (Wide.lane x (high + (C*(C^w-1)+low)))
    else
      clip B C w m (thin C w low (x >>> (80*high)))
  else Wide.splat (stride k 0) (2^46-28)

theorem groupedB_read {k a i : Nat} (hk : k < 5) (ha : a ≤ cut k) (hi : i < stride k 0)
    (m t x : Nat) :
    Wide.lane (groupedB k a m t x) i = Wide.lane x (groupedAddr k a i m t) := by
  rw [groupedB,if_pos hk,groupedAddr_parts ha hi]
  have hC : 0 < cut (k+1)+1 := by omega
  dsimp only
  split
  next hm =>
    rw [Wide.lane_splat (Wide.lane_lt ..) hi,clip_full hC hm]
  next =>
    rw [EdenReads.clip_lane (w:=5+k) hC (child_le hk) hi,
      EdenReads.thin_lane hC (by omega) (EdenReads.clipAddr_lt hC),Wide.lane_shift_right]

theorem groupedB_lane {k a i : Nat} (hk : k < 6) (ha : a ≤ cut k)
    (hi : i < stride k 0) (m t : Nat) (R : Nat → Nat) :
    (Wide.lane (groupedB k a m t (R (k+1))) i : Int) - 2^46 =
      EdenLowWire.cap (LatticeNums.read R) k (a*stride k 0+i) m t := by
  by_cases h : k < 5
  · rw [EdenLowWire.cap,if_pos h,groupedAddr_cap,LatticeNums.read,groupedB_read h ha hi]
  · have eq : k = 5 := by omega
    rw [EdenLowWire.cap,if_neg h,groupedB,if_neg h,Wide.lane_splat (by decide) hi]
    decide

theorem groupedB_lt47 {k a i : Nat} (hk : k < 6) (ha : a ≤ cut k)
    (hi : i < stride k 0) (m t : Nat) (R : Nat → Nat)
    (small : k < 5 → ∀ j < count (k+1), Wide.lane (R (k+1)) j < 2^47) :
    Wide.lane (groupedB k a m t (R (k+1))) i < 2^47 := by
  by_cases h : k < 5
  · rw [groupedB_read h ha hi]
    exact small h _ (groupedAddr_lt ..)
  · have eq : k = 5 := by omega
    rw [groupedB,if_neg h,Wide.lane_splat (by decide) hi]
    decide

end EdenStencil
#check EdenStencil.groupedB_lane
#check EdenStencil.groupedB_lt47
#print axioms EdenStencil.groupedB_lane
#print axioms EdenStencil.groupedB_lt47
