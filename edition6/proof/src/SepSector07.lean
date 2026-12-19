import SepClose0700
import SepClose0701
import SepClose0702
import SepClose0710
import SepClose0711
import SepClose0712
import SepClose0720
import SepClose0721
import SepClose0722

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector07 (m n : ℕ) (h : Raw.central 7 m n) : Account 7 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0700
  · exact done0701
  · exact done0702
  · exact done0710
  · exact done0711
  · exact done0712
  · exact done0720
  · exact done0721
  · exact done0722

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector07
