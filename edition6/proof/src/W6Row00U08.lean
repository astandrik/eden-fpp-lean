import W6Grid00U08V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row00_08 (v : Nat) (hv : v < 11) (hs : 0=0 → 8≤v) : run 0 8 v = true := by
  have lower := hs rfl
  have casesAll : v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl
  · exact key00_08_08
  · exact key00_08_09
  · exact key00_08_10

#print axioms Serial1184.Grid.row00_08
end Serial1184.Grid
