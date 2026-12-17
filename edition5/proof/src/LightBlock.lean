import RowJoin01
import PriceBridge
import HourChunk
namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 1000000
def lightBlock (p : Nat → Triple) (z : Nat → Int) (start n : Nat) : Bool :=
  (List.range' start n).all fun i => accepted01 (p i) (z i)
theorem lightBlock_eq {p : List Triple} {q : Nat → Triple}
    (h : q = Lanes.fromRows p) (z : Nat → Int) (start n : Nat) :
    lightBlock q z start n = blockCheck01 p z start n := by
  rw [h]
  rfl
#print axioms lightBlock_eq
end EdenForty.Packed
