import Q7SepClose0300
import Q7SepClose0301
import Q7SepClose0302
import Q7SepClose0303
import Q7SepClose0310
import Q7SepClose0311
import Q7SepClose0312
import Q7SepClose0313
import Q7SepClose0320
import Q7SepClose0321
import Q7SepClose0322
import Q7SepClose0323
import Q7SepClose0330
import Q7SepClose0331
import Q7SepClose0332
import Q7SepClose0333

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector03 (m n : ℕ) (h : Raw.central 3 m n) : Account 3 m n := by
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

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector03
