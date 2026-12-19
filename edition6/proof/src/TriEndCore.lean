import TriEndData
import TriClipEnd

/-! The last current against a blank counts total row mass. Collapse that
term before checking the packed vector of end prices. -/
noncomputable section
namespace EdenTri.EndPrice
open Paid Clip Packet
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000
set_option exponentiation.threshold 300000

def plain (m : Msk) : Row := ⟨0,m.val⟩

theorem class_plain (m : Msk) : cls (plain m) = m := by
  revert m
  decide +kernel

def cold (m : Msk) (a : Atm) : ℤ :=
  2 * 10^26 * (score01 (shiftRow01 1 (blank01 0)) (fun p ↦ joinInt01 a (some p)) -
    score01 (blank01 m) (fun p ↦ joinInt01 a (some p))) +
    2 * 10^26 * correction01 (plain m) a none -
    score01 (blank01 m) (fun p ↦ fluxInt01 a (some p)) - den01 * fluxCap01

theorem zero_row (m : Msk) : raw (plain m) none = blank01 m := by
  rw [raw,class_plain]
  exact raw01_zero _ none

theorem level_one (m : Msk) :
    raw (east (plain m)) none = shiftRow01 1 (blank01 0) := rfl

theorem cold_eq (m : Msk) (a : Atm) : edgeInt01 (plain m) a none = cold m a := by
  have last : score01 (raw (plain m) a) (fun p ↦ fluxInt01 none (some p)) =
      (den01:ℤ) * fluxCap01 := by
    change score01 _ (fun _ ↦ fluxCap01) = _
    rw [Join.score_const]
    exact congrArg (·*fluxCap01) (raw01_checked (cls (plain m)) 0 a).1
  rw [edgeInt01,incInt01,zero_row,level_one,last,cold]

def read (m : Msk) (x : ℤ) (s : Fin 4) : ℤ :=
  if x ≤ -29 then cold m none else if 31 ≤ x then 0 else cold m (some (x,s))

theorem read_eq (m : Msk) (x : ℤ) (s : Fin 4) :
    read m x s = edgeInt01 (plain m) (some (x,s)) none := by
  unfold read
  split
  · rename_i lo
    rw [edgeInt_first_low (plain m) x s none lo,cold_eq]
  split
  · rename_i hi
    rw [edgeInt_first_high (plain m) x s none hi]
  exact (cold_eq _ _).symm

def ok (m : Msk) (s : Fin 4) (x : ℤ) : Bool :=
  decide (per m s x ≤ 2*offset ∧ per m s x = offset - read m x s)

theorem upper_empty : cold 0 none ≤ payer := by decide +kernel

end EdenTri.EndPrice
#print axioms EdenTri.EndPrice.cold_eq
#print axioms EdenTri.EndPrice.read_eq
#print axioms EdenTri.EndPrice.upper_empty
