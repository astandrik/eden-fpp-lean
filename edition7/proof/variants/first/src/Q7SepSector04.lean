import Q7SepClose0400
import Q7SepClose0401
import Q7SepClose0402
import Q7SepClose0403
import Q7SepClose0410
import Q7SepClose0411
import Q7SepClose0412
import Q7SepClose0413
import Q7SepClose0420
import Q7SepClose0421
import Q7SepClose0422
import Q7SepClose0423
import Q7SepClose0430
import Q7SepClose0431
import Q7SepClose0432
import Q7SepClose0433

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector04 (m n : ℕ) (h : Raw.central 4 m n) : Account 4 m n := by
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

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector04
