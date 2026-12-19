import X6Dense033F

/-! Numeric counterchecks on the first class which genuinely needs a repair.
No mutated statement appears in the proving tree. -/
namespace Raw1184.Controls
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 21000000

def omitted : Input := { F33.entry with prices := fun _ ↦ 0 }
def negative : Input := { F33.entry with rays := fun _ ↦ 2^53-1 }
def erased : Input := { F33.entry with cells := fun _ ↦ 0 }

theorem paid_valid : F33.entry.slotOK Stone.book 1 67 = true := by decide +kernel
theorem omitted_charge : omitted.slotOK Stone.book 1 67 = false := by decide +kernel
theorem valid_ray : F33.entry.rowOK Stone.book 0 = true := by decide +kernel
theorem bad_ray : negative.rowOK Stone.book 0 = false := by decide +kernel

end Raw1184.Controls
#print axioms Raw1184.Controls.paid_valid
#print axioms Raw1184.Controls.omitted_charge
#print axioms Raw1184.Controls.valid_ray
#print axioms Raw1184.Controls.bad_ray
