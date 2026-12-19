import W6Group00
import W6Group01
import W6Group02
import W6Group03
import W6Group04
import W6Group05
import W6Group06
import W6Group07
import W6Group08
import W6Group09
import W6Group10
import W6Group11
import W6Group12
import W6Group13
import W6Group14
import W6Group15
import W6Group16
import W6Group17
import W6Group18
import W6Group19
import W6Group20

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem checked (d u v : Nat) (hd : d < 21) (hu : u < 11) (hv : v < 11) (hs : d=0 → u≤v) : run d u v = true := by
  have casesAll : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨ d = 6 ∨ d = 7 ∨ d = 8 ∨ d = 9 ∨ d = 10 ∨ d = 11 ∨ d = 12 ∨ d = 13 ∨ d = 14 ∨ d = 15 ∨ d = 16 ∨ d = 17 ∨ d = 18 ∨ d = 19 ∨ d = 20 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact gap00 u v hu hv hs
  · exact gap01 u v hu hv hs
  · exact gap02 u v hu hv hs
  · exact gap03 u v hu hv hs
  · exact gap04 u v hu hv hs
  · exact gap05 u v hu hv hs
  · exact gap06 u v hu hv hs
  · exact gap07 u v hu hv hs
  · exact gap08 u v hu hv hs
  · exact gap09 u v hu hv hs
  · exact gap10 u v hu hv hs
  · exact gap11 u v hu hv hs
  · exact gap12 u v hu hv hs
  · exact gap13 u v hu hv hs
  · exact gap14 u v hu hv hs
  · exact gap15 u v hu hv hs
  · exact gap16 u v hu hv hs
  · exact gap17 u v hu hv hs
  · exact gap18 u v hu hv hs
  · exact gap19 u v hu hv hs
  · exact gap20 u v hu hv hs

#print axioms Serial1184.Grid.checked
end Serial1184.Grid
