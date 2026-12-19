import W6Row20U00
import W6Row20U01
import W6Row20U02
import W6Row20U03
import W6Row20U04
import W6Row20U05
import W6Row20U06
import W6Row20U07
import W6Row20U08
import W6Row20U09
import W6Row20U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap20 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 20=0 → u≤v) : run 20 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row20_00 v hv hs
  · exact row20_01 v hv hs
  · exact row20_02 v hv hs
  · exact row20_03 v hv hs
  · exact row20_04 v hv hs
  · exact row20_05 v hv hs
  · exact row20_06 v hv hs
  · exact row20_07 v hv hs
  · exact row20_08 v hv hs
  · exact row20_09 v hv hs
  · exact row20_10 v hv hs

#print axioms Serial1184.Grid.gap20
end Serial1184.Grid
