import ClipBand
import Stencil
import ReadQuick

/-! Exact simultaneous comparison on a band with two fixed exterior digits. -/
namespace EdenStencil
open EdenBaseFast Wide

/-- A mask for the middle words containing a zero, produced by copying the
previous mask under each positive leading digit. -/
def midActive (B : Nat) : Nat → Nat
  | 0 => 0
  | w+1 =>
    let n := B^w
    EdenReads.join n (splat n (2^80-1)) (EdenReads.repeatAt n (midActive B w) (B-1))

theorem active_small {B : Nat} (hB : 0 < B) (w : Nat) :
    midActive B w < 2^(80*B^w) := by
  induction w with
  | zero => simp [midActive]
  | succ w ih =>
    rw [midActive,Nat.pow_succ B w,show B^w*B = B^w + B^w*(B-1) by
      conv => lhs; rhs; rw [show B = B-1+1 by omega]
      rw [Nat.mul_succ,Nat.add_comm]]
    exact EdenReads.join_small (EdenReads.at_small ih (B-1))

theorem active_lane_zero {B w i : Nat} (hB : 0 < B) (hi : i < B^w)
    (hz : hasZero B i w = true) : lane (midActive B w) i = 2^80-1 := by
  induction w generalizing i with
  | zero => simp [hasZero] at hz
  | succ w ih =>
    have h := Nat.pow_pos (n:=w) hB
    rw [midActive]
    by_cases small : i < B^w
    · exact (EdenReads.join_left _ _ small).trans (lane_splat (by decide) small)
    have digit : i/B^w < B := (Nat.div_lt_iff_lt_mul h).mpr (by rwa [← Nat.pow_succ'])
    have nonzero : i/B^w ≠ 0 := by
      rw [ne_eq,Nat.div_eq_zero_iff]
      omega
    rw [has_succ,Nat.mod_eq_of_lt digit] at hz
    simp only [beq_eq_false_iff_ne.mpr nonzero,Bool.or_false] at hz
    have low : hasZero B (i%B^w) w = true := by
      have stable (w i : Nat) : hasZero B (i%B^w) w = hasZero B i w := by
        induction w generalizing i with
        | zero => rfl
        | succ w h =>
          rw [hasZero,hasZero,Nat.pow_succ',Nat.mod_mod_of_dvd _ (Nat.dvd_mul_right _ _),
            Nat.mod_mul_right_div_self,h]
      rwa [stable]
    have hr := Nat.mod_lt i h
    have eq : i = B^w+(B^w*(i/B^w-1)+i%B^w) := by
      have u := Nat.sub_add_cancel (show 1 ≤ i/B^w from Nat.pos_of_ne_zero nonzero)
      have v := Nat.div_add_mod i (B^w)
      have g := congrArg (fun z ↦ B^w * z) u
      simp only [Nat.mul_add,Nat.mul_one] at g
      omega
    change EdenReads.lane _ _ = _
    conv => lhs; arg 2; rw [eq]
    have digit' : i/B^w-1 < B-1 := Nat.sub_lt_sub_right (Nat.pos_of_ne_zero nonzero) digit
    rw [EdenReads.join_right, EdenReads.at_lane (active_small hB w) digit' hr]
    exact ih hr low

def equalMask (k t : Nat) :=
  if t = 0 then splat (stride k 0) (2^80-1) else midActive (cut k+1) (5+k)

theorem equalMask_lane {k t i : Nat} (hi : i < stride k 0)
    (hs : t = 0 ∨ hasZero (cut k+1) i (5+k) = true) :
    lane (equalMask k t) i = 2^80-1 := by
  unfold equalMask
  split
  · exact lane_splat (by decide) hi
  next ht => exact active_lane_zero (Nat.succ_pos _) hi (hs.resolve_left ht)

def equalStep (k t left right cap : Nat) :=
  let n := stride k 0
  let r := EdenReads.fastPerm (cut k+1) (5+k) right
  leAll n ((left+r) &&& equalMask k t) (cap + splat n (2^46))

private theorem sum_bound {n a b : Nat}
    (sa : ∀ i < n, lane a i < 2^47) (sb : ∀ i < n, lane b i < 2^47) :
    (∀ i < n, lane a i + lane b i < 2^80) ∧ (∀ i < n, lane (a+b) i < 2^79) := by
  have sm (i : Nat) (hi : i < n) : lane a i + lane b i < 2^80 := by
    have := sa i hi
    have := sb i hi
    omega
  refine ⟨sm, fun i hi ↦ ?_⟩
  rw [lane_add sm hi]
  have := sa i hi
  have := sb i hi
  omega

theorem flip_mid {k i : Nat} (hi : i < stride k 0) :
    EdenLowWire.flip k i 0 = EdenReads.revDigits (cut k+1) (5+k) i := by
  rw [EdenLowWire.flip,encode,show 6+k = (5+k)+1 by omega,packFront,
      EdenReads.revDigits_eq_pack (B:=cut k+1) (w:=5+k) (by omega) hi]
  simp only [if_true,Nat.zero_mul,Nat.zero_add]
  apply EdenReads.pack_congr
  intro j hj
  rw [if_neg (by omega),digit,stride,show 5+k-(5+k+1-(j+1)) = j by omega]

theorem flip_mid_lt {k i : Nat} (hi : i < stride k 0) :
    EdenLowWire.flip k i 0 < stride k 0 := by
  rw [flip_mid hi]
  exact EdenReads.revDigits_lt (Nat.succ_pos _) hi

theorem equalStep_sound {k t i l r c : Nat} (hk : k < 5) (hi : i < stride k 0)
    (hs : t = 0 ∨ hasZero (cut k+1) i (5+k) = true)
    (sl : ∀ j < stride k 0, lane l j < 2^47)
    (sr : ∀ j < stride k 0, lane r j < 2^47)
    (sc : ∀ j < stride k 0, lane c j < 2^47)
    (ok : equalStep k t l r c = true) :
    ((lane l i:Int)-2^46) + ((lane r (EdenLowWire.flip k i 0):Int)-2^46) ≤
      (lane c i:Int)-2^46 := by
  let n := stride k 0
  let z := EdenReads.permute (cut k+1) (5+k) r
  have rz (j : Nat) (hj : j < n) : lane z j = lane r (EdenLowWire.flip k j 0) := by
    rw [flip_mid hj]
    exact EdenReads.permute_lane r hk hj
  have sz (j : Nat) (hj : j < n) : lane z j < 2^47 := by
    rw [rz j hj]
    exact sr _ (flip_mid_lt hj)
  have ss (j : Nat) (hj : j < n) : lane (splat n (2^46)) j < 2^47 := by
    rw [lane_splat (by decide) hj]
    decide
  obtain ⟨la,lf⟩ := sum_bound sl sz
  obtain ⟨ra,rf⟩ := sum_bound sc ss
  have left : fits n ((l+z) &&& equalMask k t) = true := by
    refine (fits_iff ..).mpr fun j hj ↦ ?_
    rw [lane_and]
    exact Nat.lt_of_le_of_lt Nat.and_le_left (lf j hj)
  have right : fits n (c + splat n (2^46)) = true := (fits_iff ..).mpr rf
  rw [equalStep,EdenReads.quick_eq hk] at ok
  have e := leAll_sound left right ok i hi
  rw [lane_and,equalMask_lane hi hs,maskSelf _ (lane_lt ..),
    lane_add la hi,lane_add ra hi,lane_splat (by decide) hi,rz i hi] at e
  omega

end EdenStencil
#print axioms EdenStencil.equalStep_sound
