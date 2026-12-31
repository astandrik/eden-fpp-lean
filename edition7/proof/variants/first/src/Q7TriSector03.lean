import Q7TriClose0300
import Q7TriClose0301
import Q7TriClose0302
import Q7TriClose0303
import Q7TriClose0310
import Q7TriClose0311
import Q7TriClose0312
import Q7TriClose0313
import Q7TriClose0320
import Q7TriClose0321
import Q7TriClose0322
import Q7TriClose0323
import Q7TriClose0330
import Q7TriClose0331
import Q7TriClose0332
import Q7TriClose0333

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector03 (m n : ℕ) (h : Raw.central 3 m n) :
    Claims Tilt.profit Tilt.tilt 3 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0300
  · exact done0301
  · exact done0302
  · exact done0303
  · exact done0310
  · exact done0311
  · exact done0312
  · exact done0313
  · exact done0320
  · exact done0321
  · exact done0322
  · exact done0323
  · exact done0330
  · exact done0331
  · exact done0332
  · exact done0333

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector03
