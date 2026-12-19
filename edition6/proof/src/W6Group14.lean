import W6Row14U00
import W6Row14U01
import W6Row14U02
import W6Row14U03
import W6Row14U04
import W6Row14U05
import W6Row14U06
import W6Row14U07
import W6Row14U08
import W6Row14U09
import W6Row14U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap14 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 14=0 → u≤v) : run 14 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row14_00 v hv hs
  · exact row14_01 v hv hs
  · exact row14_02 v hv hs
  · exact row14_03 v hv hs
  · exact row14_04 v hv hs
  · exact row14_05 v hv hs
  · exact row14_06 v hv hs
  · exact row14_07 v hv hs
  · exact row14_08 v hv hs
  · exact row14_09 v hv hs
  · exact row14_10 v hv hs

#print axioms Serial1184.Grid.gap14
end Serial1184.Grid
