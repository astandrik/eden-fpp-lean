import Q7TriClose0900
import Q7TriClose0901
import Q7TriClose0902
import Q7TriClose0903
import Q7TriClose0910
import Q7TriClose0911
import Q7TriClose0912
import Q7TriClose0913
import Q7TriClose0920
import Q7TriClose0921
import Q7TriClose0922
import Q7TriClose0923
import Q7TriClose0930
import Q7TriClose0931
import Q7TriClose0932
import Q7TriClose0933

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector09 (m n : ℕ) (h : Raw.central 9 m n) :
    Claims Tilt.profit Tilt.tilt 9 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0900
  · exact done0901
  · exact done0902
  · exact done0903
  · exact done0910
  · exact done0911
  · exact done0912
  · exact done0913
  · exact done0920
  · exact done0921
  · exact done0922
  · exact done0923
  · exact done0930
  · exact done0931
  · exact done0932
  · exact done0933

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector09
