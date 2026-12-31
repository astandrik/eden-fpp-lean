import W7Grid00U10V10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem row00_10 (v : Nat) (hv : v < 11) (hs : 0=0 → 10≤v) : run 0 10 v = true := by
  have lower := hs rfl
  have casesAll : v = 10 := by omega
  rcases casesAll with rfl
  · exact key00_10_10

#print axioms Serial1329.Grid.row00_10
end Serial1329.Grid
