import W6Balanced

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Aligned1184
open Finset

open Signed1184 Signed1184.Layout

/-- Shift the row only once. The exact premium at the lower saturated
coordinate is the prefix maximum, with the shared bias removed only once. -/
def peakNat (x : ℕ) : ℕ → ℕ
  | 0 => x % 2^63
  | i+1 =>
    let y := cut63 (i+1) x
    let p := peakNat x i
    y + (p-y)

theorem peakNat_eq (f : Cells) (j n : ℕ) (h : (f j == 0) = false) :
    (peakNat (f j) n:ℤ) - 2^62 = peak (pick f j) n := by
  induction n with
  | zero => simp [peakNat,peak,pick,h]
  | succ n ih =>
    rw [peakNat,peak,← ih,pick,if_neg (by simp [h])]
    unfold cut63
    omega

def cost (f : Cells) (d e j : ℕ) : ℤ :=
  let x := f j
  if x == 0 then 0 else
    let h := 3*(e-d)
    let m := nx d-1
    let tail := x >>> (63*(h+1))
    let z := (widen (prefix63 m tail):ℤ) - (repeatWord 512 (2^62) m:ℤ)
    ((peakNat x h : ℤ) - 2^62) + (z <<< 512)

theorem cost_eq (f : Cells) (d e j : ℕ) :
    cost f d e j = widenColumn f d e j := by
  by_cases h : (f j == 0) = true
  · simp only [cost,widenColumn,if_pos h]
  simp only [cost,widenColumn,if_neg h, Nat.cast_ofNat]
  rw [peakNat_eq f j _ (Bool.eq_false_iff.mpr h)]

def unitCost (f : Cells) (d e : ℕ) : ℤ :=
  collect (512*nx d) (cost f d e) whole 0

theorem unitCost_eq (f : Cells) (d e : ℕ) (hd : d < 21) :
    unitCost f d e = sheet f d e := by
  rw [← fastSheet_eq _ _ _ hd,unitCost,fastSheet,funext (cost_eq f d e)]

def aligned (p marker : ℕ) (f : Cells) (d e : ℕ) :=
  (((p:ℤ) - amount*unitCost f d e).toNat &&& marker) == marker

theorem aligned_eq (p marker : ℕ) (f : Cells) (d e : ℕ) (hd : d < 21) :
    aligned p marker f d e = test p marker f d e := by
  rw [aligned,unitCost_eq _ _ _ hd]
  rfl

#print axioms Aligned1184.peakNat_eq
#print axioms Aligned1184.aligned_eq
end Aligned1184
