import Q7TriClose0700
import Q7TriClose0701
import Q7TriClose0702
import Q7TriClose0703
import Q7TriClose0710
import Q7TriClose0711
import Q7TriClose0712
import Q7TriClose0713
import Q7TriClose0720
import Q7TriClose0721
import Q7TriClose0722
import Q7TriClose0723
import Q7TriClose0730
import Q7TriClose0731
import Q7TriClose0732
import Q7TriClose0733

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector07 (m n : ℕ) (h : Raw.central 7 m n) :
    Claims Tilt.profit Tilt.tilt 7 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0700
  · exact done0701
  · exact done0702
  · exact done0703
  · exact done0710
  · exact done0711
  · exact done0712
  · exact done0713
  · exact done0720
  · exact done0721
  · exact done0722
  · exact done0723
  · exact done0730
  · exact done0731
  · exact done0732
  · exact done0733

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector07
