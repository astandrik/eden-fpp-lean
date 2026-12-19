import W6Grid18U01V00
import W6Grid18U01V04
import W6Grid18U01V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row18_01 (v : Nat) (hv : v < 11) (_hs : 18=0 → 1≤v) : run 18 1 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key18_01_00
  · exact key18_01_01
  · exact key18_01_02
  · exact key18_01_03
  · exact key18_01_04
  · exact key18_01_05
  · exact key18_01_06
  · exact key18_01_07
  · exact key18_01_08
  · exact key18_01_09
  · exact key18_01_10

#print axioms Serial1184.Grid.row18_01
end Serial1184.Grid
