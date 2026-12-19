import W6Row12U00
import W6Row12U01
import W6Row12U02
import W6Row12U03
import W6Row12U04
import W6Row12U05
import W6Row12U06
import W6Row12U07
import W6Row12U08
import W6Row12U09
import W6Row12U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap12 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 12=0 → u≤v) : run 12 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row12_00 v hv hs
  · exact row12_01 v hv hs
  · exact row12_02 v hv hs
  · exact row12_03 v hv hs
  · exact row12_04 v hv hs
  · exact row12_05 v hv hs
  · exact row12_06 v hv hs
  · exact row12_07 v hv hs
  · exact row12_08 v hv hs
  · exact row12_09 v hv hs
  · exact row12_10 v hv hs

#print axioms Serial1184.Grid.gap12
end Serial1184.Grid
