import W6Grid18U06V00
import W6Grid18U06V04
import W6Grid18U06V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row18_06 (v : Nat) (hv : v < 11) (_hs : 18=0 → 6≤v) : run 18 6 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key18_06_00
  · exact key18_06_01
  · exact key18_06_02
  · exact key18_06_03
  · exact key18_06_04
  · exact key18_06_05
  · exact key18_06_06
  · exact key18_06_07
  · exact key18_06_08
  · exact key18_06_09
  · exact key18_06_10

#print axioms Serial1184.Grid.row18_06
end Serial1184.Grid
