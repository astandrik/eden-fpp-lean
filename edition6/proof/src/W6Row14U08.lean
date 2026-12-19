import W6Grid14U08V00
import W6Grid14U08V04
import W6Grid14U08V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row14_08 (v : Nat) (hv : v < 11) (_hs : 14=0 → 8≤v) : run 14 8 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key14_08_00
  · exact key14_08_01
  · exact key14_08_02
  · exact key14_08_03
  · exact key14_08_04
  · exact key14_08_05
  · exact key14_08_06
  · exact key14_08_07
  · exact key14_08_08
  · exact key14_08_09
  · exact key14_08_10

#print axioms Serial1184.Grid.row14_08
end Serial1184.Grid
