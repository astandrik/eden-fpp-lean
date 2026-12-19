import SepClose0300
import SepClose0301
import SepClose0302
import SepClose0310
import SepClose0311
import SepClose0312
import SepClose0320
import SepClose0321
import SepClose0322

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector03 (m n : ℕ) (h : Raw.central 3 m n) : Account 3 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0300
  · exact done0301
  · exact done0302
  · exact done0310
  · exact done0311
  · exact done0312
  · exact done0320
  · exact done0321
  · exact done0322

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector03
