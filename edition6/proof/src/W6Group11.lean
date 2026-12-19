import W6Row11U00
import W6Row11U01
import W6Row11U02
import W6Row11U03
import W6Row11U04
import W6Row11U05
import W6Row11U06
import W6Row11U07
import W6Row11U08
import W6Row11U09
import W6Row11U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap11 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 11=0 → u≤v) : run 11 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row11_00 v hv hs
  · exact row11_01 v hv hs
  · exact row11_02 v hv hs
  · exact row11_03 v hv hs
  · exact row11_04 v hv hs
  · exact row11_05 v hv hs
  · exact row11_06 v hv hs
  · exact row11_07 v hv hs
  · exact row11_08 v hv hs
  · exact row11_09 v hv hs
  · exact row11_10 v hv hs

#print axioms Serial1184.Grid.gap11
end Serial1184.Grid
