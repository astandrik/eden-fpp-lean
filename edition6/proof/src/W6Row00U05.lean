import W6Grid00U05V05
import W6Grid00U05V09

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row00_05 (v : Nat) (hv : v < 11) (hs : 0=0 → 5≤v) : run 0 5 v = true := by
  have lower := hs rfl
  have casesAll : v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl
  · exact key00_05_05
  · exact key00_05_06
  · exact key00_05_07
  · exact key00_05_08
  · exact key00_05_09
  · exact key00_05_10

#print axioms Serial1184.Grid.row00_05
end Serial1184.Grid
