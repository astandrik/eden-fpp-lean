import SepClose0600
import SepClose0601
import SepClose0602
import SepClose0610
import SepClose0611
import SepClose0612
import SepClose0620
import SepClose0621
import SepClose0622

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector06 (m n : ℕ) (h : Raw.central 6 m n) : Account 6 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0600
  · exact done0601
  · exact done0602
  · exact done0610
  · exact done0611
  · exact done0612
  · exact done0620
  · exact done0621
  · exact done0622

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector06
