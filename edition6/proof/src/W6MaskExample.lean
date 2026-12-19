import W6States

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Marked1184.MaskExample
open Finset

/-! Reach every mask through legal arrows. The lower row is a source
for vertical births into the prescribed subset of the new row. -/
noncomputable section

def replay (s : State) : List Arrow → Option (List Row)
  | [] => some s.rows
  | p :: ps => if p ∈ moves s.y s.rows then replay (advance s p) ps else none

def east (i : ℤ) : Arrow := ((i,0),(i+1,0))
def north (i : ℤ) : Arrow := ((i,0),(i,1))
def startLine := [east 0,east 1,east 2,east 3]
def full : Row := ⟨4,8,by decide⟩
def pattern (u : Fin 11) :=
  startLine ++ (([0,1,2,3,4]:List ℤ).filter (Arithmetic1184.occupied u.val)).map
    (fun j => north (4-j))

theorem five :
    replay seed startLine = some [full] ∧ (slots full).card = 5 ∧
    Arithmetic1184.flag full.u = 0 := by
  decide +kernel

theorem allMasks : ∀ u : Fin 11,
    replay seed (pattern u) = some [full,⟨4,u.val,u.isLt⟩] := by
  decide +kernel

theorem dropped :
    replay seed (startLine ++ [north 4,north 0]) = some [full,single 4] ∧
    4 ∉ slots (single 4) := by
  decide +kernel

#check five
#check allMasks
#check dropped
end

#print axioms Marked1184.MaskExample.five
#print axioms Marked1184.MaskExample.allMasks
#print axioms Marked1184.MaskExample.dropped
end Marked1184.MaskExample
