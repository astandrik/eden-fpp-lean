import X7Allowed

/-! Explicit independent admissibility check for a cutting plane. No claim
on the values of the two physical projections is needed for this step. -/
namespace Rim7
open Signed1329
set_option autoImplicit false
set_option maxHeartbeats 600000
set_option maxRecDepth 13000

theorem cut_codes :
    admissible 6 34553 ∧ admissible 0 41988 ∧
    height 34553 = -4 ∧ shape 34553 = 6 ∧ threshold 34553 = 2 ∧ mark 34553 = 1 ∧
    height 41988 = 4 ∧ shape 41988 = 5 ∧ threshold 41988 = -3 ∧ mark 41988 = 3 := by
  decide +kernel

theorem cut_allowed : allowed 6 9 8 34553 41988 := by
  change NoExit.window 6 9 8 6 5 (-4) (-3) 4 (-3)
  intro A B C E hAB hCE hAC _ k
  have left (hk : A k) : False := by
    have b := (hAB.1 k hk).1
    have := (hAC k hk).1
    omega
  have lside (hk : B k) : False := by
    have b := (hAB.2.1 k hk).1
    have := hAB.2.2.2.2 k hk
    omega
  have right (hk : C k) : False := by
    have b := (hCE.1 k hk).1
    have := (hCE.2.2.1 k hk).1
    omega
  have rside (hk : E k) : False := by
    have b := (hCE.2.1 k hk).1
    have := hCE.2.2.2.2 k hk
    omega
  exact ⟨left,lside,right,rside⟩

#check cut_allowed
#print axioms cut_codes
#print axioms cut_allowed
end Rim7
