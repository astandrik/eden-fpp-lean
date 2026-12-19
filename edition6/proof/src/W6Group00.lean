import W6Row00U00
import W6Row00U01
import W6Row00U02
import W6Row00U03
import W6Row00U04
import W6Row00U05
import W6Row00U06
import W6Row00U07
import W6Row00U08
import W6Row00U09
import W6Row00U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap00 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 0=0 → u≤v) : run 0 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row00_00 v hv hs
  · exact row00_01 v hv hs
  · exact row00_02 v hv hs
  · exact row00_03 v hv hs
  · exact row00_04 v hv hs
  · exact row00_05 v hv hs
  · exact row00_06 v hv hs
  · exact row00_07 v hv hs
  · exact row00_08 v hv hs
  · exact row00_09 v hv hs
  · exact row00_10 v hv hs

#print axioms Serial1184.Grid.gap00
end Serial1184.Grid
