import W6Grid17U00V00
import W6Grid17U00V04
import W6Grid17U00V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row17_00 (v : Nat) (hv : v < 11) (_hs : 17=0 → 0≤v) : run 17 0 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key17_00_00
  · exact key17_00_01
  · exact key17_00_02
  · exact key17_00_03
  · exact key17_00_04
  · exact key17_00_05
  · exact key17_00_06
  · exact key17_00_07
  · exact key17_00_08
  · exact key17_00_09
  · exact key17_00_10

#print axioms Serial1184.Grid.row17_00
end Serial1184.Grid
