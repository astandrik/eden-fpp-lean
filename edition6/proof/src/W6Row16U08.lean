import W6Grid16U08V00
import W6Grid16U08V04
import W6Grid16U08V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row16_08 (v : Nat) (hv : v < 11) (_hs : 16=0 → 8≤v) : run 16 8 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key16_08_00
  · exact key16_08_01
  · exact key16_08_02
  · exact key16_08_03
  · exact key16_08_04
  · exact key16_08_05
  · exact key16_08_06
  · exact key16_08_07
  · exact key16_08_08
  · exact key16_08_09
  · exact key16_08_10

#print axioms Serial1184.Grid.row16_08
end Serial1184.Grid
