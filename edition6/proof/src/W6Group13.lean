import W6Row13U00
import W6Row13U01
import W6Row13U02
import W6Row13U03
import W6Row13U04
import W6Row13U05
import W6Row13U06
import W6Row13U07
import W6Row13U08
import W6Row13U09
import W6Row13U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap13 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 13=0 → u≤v) : run 13 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row13_00 v hv hs
  · exact row13_01 v hv hs
  · exact row13_02 v hv hs
  · exact row13_03 v hv hs
  · exact row13_04 v hv hs
  · exact row13_05 v hv hs
  · exact row13_06 v hv hs
  · exact row13_07 v hv hs
  · exact row13_08 v hv hs
  · exact row13_09 v hv hs
  · exact row13_10 v hv hs

#print axioms Serial1184.Grid.gap13
end Serial1184.Grid
