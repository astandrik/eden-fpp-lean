import W6Grid13U07V00
import W6Grid13U07V04
import W6Grid13U07V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row13_07 (v : Nat) (hv : v < 11) (_hs : 13=0 → 7≤v) : run 13 7 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key13_07_00
  · exact key13_07_01
  · exact key13_07_02
  · exact key13_07_03
  · exact key13_07_04
  · exact key13_07_05
  · exact key13_07_06
  · exact key13_07_07
  · exact key13_07_08
  · exact key13_07_09
  · exact key13_07_10

#print axioms Serial1184.Grid.row13_07
end Serial1184.Grid
