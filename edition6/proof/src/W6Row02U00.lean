import W6Grid02U00V00
import W6Grid02U00V04
import W6Grid02U00V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row02_00 (v : Nat) (hv : v < 11) (_hs : 2=0 → 0≤v) : run 2 0 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key02_00_00
  · exact key02_00_01
  · exact key02_00_02
  · exact key02_00_03
  · exact key02_00_04
  · exact key02_00_05
  · exact key02_00_06
  · exact key02_00_07
  · exact key02_00_08
  · exact key02_00_09
  · exact key02_00_10

#print axioms Serial1184.Grid.row02_00
end Serial1184.Grid
