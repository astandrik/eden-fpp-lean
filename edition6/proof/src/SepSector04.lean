import SepClose0400
import SepClose0401
import SepClose0402
import SepClose0410
import SepClose0411
import SepClose0412
import SepClose0420
import SepClose0421
import SepClose0422

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector04 (m n : ℕ) (h : Raw.central 4 m n) : Account 4 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0400
  · exact done0401
  · exact done0402
  · exact done0410
  · exact done0411
  · exact done0412
  · exact done0420
  · exact done0421
  · exact done0422

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector04
