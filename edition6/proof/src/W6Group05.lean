import W6Row05U00
import W6Row05U01
import W6Row05U02
import W6Row05U03
import W6Row05U04
import W6Row05U05
import W6Row05U06
import W6Row05U07
import W6Row05U08
import W6Row05U09
import W6Row05U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap05 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 5=0 → u≤v) : run 5 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row05_00 v hv hs
  · exact row05_01 v hv hs
  · exact row05_02 v hv hs
  · exact row05_03 v hv hs
  · exact row05_04 v hv hs
  · exact row05_05 v hv hs
  · exact row05_06 v hv hs
  · exact row05_07 v hv hs
  · exact row05_08 v hv hs
  · exact row05_09 v hv hs
  · exact row05_10 v hv hs

#print axioms Serial1184.Grid.gap05
end Serial1184.Grid
