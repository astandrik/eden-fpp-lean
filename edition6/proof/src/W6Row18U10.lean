import W6Grid18U10V00
import W6Grid18U10V04
import W6Grid18U10V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row18_10 (v : Nat) (hv : v < 11) (_hs : 18=0 → 10≤v) : run 18 10 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key18_10_00
  · exact key18_10_01
  · exact key18_10_02
  · exact key18_10_03
  · exact key18_10_04
  · exact key18_10_05
  · exact key18_10_06
  · exact key18_10_07
  · exact key18_10_08
  · exact key18_10_09
  · exact key18_10_10

#print axioms Serial1184.Grid.row18_10
end Serial1184.Grid
