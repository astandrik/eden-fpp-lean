import Q7TriBill00111
import Q7TriFix00111

/-! The old two-address treatment and the corrected five-address treatment
on the same original law, prices, tree and right-hand mask. -/
namespace EdenSeven.Reprice.Boundary
open EdenSeven.R00111 EdenSeven.Reprice.V0011 EdenSeven.Reprice.Bill00111
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 16000000
set_option exponentiation.threshold 40000000

def previous : List Repair := [fix0,fix1]

theorem identity :
    fixes = previous ++ [fix2,fix3,fix4] ∧
    (fix2.t,fix2.k) = (204,75) ∧ (fix3.t,fix3.k) = (308,75) ∧
    (fix4.t,fix4.k) = (412,75) := by
  exact ⟨rfl,rfl,rfl,rfl⟩

theorem blocked :
    (reduced flagR (removed previous)).testBit (256*31514+255) = true ∧
    (field 256 (used newforest 2+bias).toNat 31514 : Int) - 2^255 = 19318776593 ∧
    (field 256 (payR 2+bias).toNat 31514 : Int) - 2^255 = 18395298317 := by
  decide +kernel

theorem refused :
    far (reduced flagR (removed previous)) payR newforest = false := by
  decide +kernel

theorem accepted :
    far (reduced flagR (removed fixes)) payR newforest = true ∧
    repairs 0 flagL payL payR c0011 fixes = true := ⟨paid,repaired⟩

end EdenSeven.Reprice.Boundary
#print axioms EdenSeven.Reprice.Boundary.identity
#print axioms EdenSeven.Reprice.Boundary.blocked
#print axioms EdenSeven.Reprice.Boundary.refused
#print axioms EdenSeven.Reprice.Boundary.accepted
