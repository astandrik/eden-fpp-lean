import PilotDirect01
import SpreadRows01

/-! Test only. Mutate a real accepted row at the first, middle and last column.
Do not allow rejection solely by the coarser width guard. -/
namespace EdenForty.Packed.Controls
open EdenPrice
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0

def bit (j : ℕ) : ℤ := ((1 : ℕ) <<< (256*j) : ℕ)

def edits (p : Triple) : List Triple :=
  [⟨p.x + 1, p.y, p.z⟩, ⟨p.x - 1, p.y, p.z⟩,
   ⟨p.x, p.y + bit 66, p.z⟩, ⟨p.x, p.y - bit 66, p.z⟩,
   ⟨p.x, p.y, p.z + bit 132⟩, ⟨p.x, p.y, p.z - bit 132⟩]

def roundErrors (p : Triple) (z : ℤ) : Bool :=
  accepted01 p z && (edits p).all fun q ↦ boundedRow01 q && !signed01 q z

theorem reject_edits : roundErrors directSelected193 direct193 = true := by decide +kernel

def intervalErrors (p : Triple) : Bool :=
  let c : Triple := ⟨2*p.x, 2*p.y, 2*p.z⟩
  let r : Triple := ⟨0,0,0⟩
  spreadRows01 [p] [c] [r] &&
  !spreadRows01 [] [c] [r] &&
  !spreadRows01 [p] [] [r] &&
  !spreadRows01 [p] [c] [] &&
  (edits p).all fun q ↦ goodTriple01 q && !inTriple01 q c r

theorem reject_interval_errors : intervalErrors directSelected193 = true := by decide +kernel

end EdenForty.Packed.Controls
#print axioms EdenForty.Packed.Controls.reject_edits
#print axioms EdenForty.Packed.Controls.reject_interval_errors
