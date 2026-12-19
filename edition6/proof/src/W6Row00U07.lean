import W6Grid00U07V07

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row00_07 (v : Nat) (hv : v < 11) (hs : 0=0 → 7≤v) : run 0 7 v = true := by
  have lower := hs rfl
  have casesAll : v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl
  · exact key00_07_07
  · exact key00_07_08
  · exact key00_07_09
  · exact key00_07_10

#print axioms Serial1184.Grid.row00_07
end Serial1184.Grid
