import Q7TriClose0400
import Q7TriClose0401
import Q7TriClose0402
import Q7TriClose0403
import Q7TriClose0410
import Q7TriClose0411
import Q7TriClose0412
import Q7TriClose0413
import Q7TriClose0420
import Q7TriClose0421
import Q7TriClose0422
import Q7TriClose0423
import Q7TriClose0430
import Q7TriClose0431
import Q7TriClose0432
import Q7TriClose0433

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector04 (m n : ℕ) (h : Raw.central 4 m n) :
    Claims Tilt.profit Tilt.tilt 4 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0400
  · exact done0401
  · exact done0402
  · exact done0403
  · exact done0410
  · exact done0411
  · exact done0412
  · exact done0413
  · exact done0420
  · exact done0421
  · exact done0422
  · exact done0423
  · exact done0430
  · exact done0431
  · exact done0432
  · exact done0433

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector04
