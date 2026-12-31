import Q7TriClose0600
import Q7TriClose0601
import Q7TriClose0602
import Q7TriClose0603
import Q7TriClose0610
import Q7TriClose0611
import Q7TriClose0612
import Q7TriClose0613
import Q7TriClose0620
import Q7TriClose0621
import Q7TriClose0622
import Q7TriClose0623
import Q7TriClose0630
import Q7TriClose0631
import Q7TriClose0632
import Q7TriClose0633

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector06 (m n : ℕ) (h : Raw.central 6 m n) :
    Claims Tilt.profit Tilt.tilt 6 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0600
  · exact done0601
  · exact done0602
  · exact done0603
  · exact done0610
  · exact done0611
  · exact done0612
  · exact done0613
  · exact done0620
  · exact done0621
  · exact done0622
  · exact done0623
  · exact done0630
  · exact done0631
  · exact done0632
  · exact done0633

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector06
