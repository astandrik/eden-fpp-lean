import Q7TriClose1601

/-! Small independent negative and positive controls at the deepest seam. -/
namespace EdenSeven.Reprice.Controls
open EdenSeven.R16010 EdenSeven.Reprice.V1601 EdenSeven.Reprice.Bill16010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000

def bad : Cut := ⟨(fun _ ↦ 0),0,0,0⟩

theorem real_repair :
    examine 16 flagL payL payR c1601 fix0 = true := by decide +kernel

theorem stale_height :
    examine 16 flagL payL payR c1601 { fix0 with k := 108 } = false := by decide +kernel

theorem low_column :
    checkCols 16 { fix0 with ray := bad } 0 c1601 = false := by decide +kernel

theorem low_budget :
    near 16 flagL payL fix0.ray bad = false := by decide +kernel

theorem unpaid :
    checkBill { fix0 with bill := ⟨(fun _ ↦ 2^96-1),0,0,0⟩ } payR = false := by decide +kernel

theorem moved :
    (deleted (removed fixes)).testBit (spot fix0.t fix0.k) = true := by decide +kernel

theorem escaped :
    (reduced flagR (removed fixes)).testBit (spot fix0.t fix0.k) = false := by decide +kernel

theorem adjacent :
    (deleted (removed fixes)).testBit (spot fix0.t (fix0.k+1)) = false := by decide +kernel

theorem lost :
    far flagR payR newforest = false := by decide +kernel

end EdenSeven.Reprice.Controls
#print axioms EdenSeven.Reprice.Controls.real_repair
#print axioms EdenSeven.Reprice.Controls.stale_height
#print axioms EdenSeven.Reprice.Controls.low_column
#print axioms EdenSeven.Reprice.Controls.low_budget
#print axioms EdenSeven.Reprice.Controls.unpaid
#print axioms EdenSeven.Reprice.Controls.moved
#print axioms EdenSeven.Reprice.Controls.escaped
#print axioms EdenSeven.Reprice.Controls.adjacent
#print axioms EdenSeven.Reprice.Controls.lost

