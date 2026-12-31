import Q7TriClose0800
import Q7TriClose0801
import Q7TriClose0802
import Q7TriClose0803
import Q7TriClose0810
import Q7TriClose0811
import Q7TriClose0812
import Q7TriClose0813
import Q7TriClose0820
import Q7TriClose0821
import Q7TriClose0822
import Q7TriClose0823
import Q7TriClose0830
import Q7TriClose0831
import Q7TriClose0832
import Q7TriClose0833

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector08 (m n : ℕ) (h : Raw.central 8 m n) :
    Claims Tilt.profit Tilt.tilt 8 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0800
  · exact done0801
  · exact done0802
  · exact done0803
  · exact done0810
  · exact done0811
  · exact done0812
  · exact done0813
  · exact done0820
  · exact done0821
  · exact done0822
  · exact done0823
  · exact done0830
  · exact done0831
  · exact done0832
  · exact done0833

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector08
