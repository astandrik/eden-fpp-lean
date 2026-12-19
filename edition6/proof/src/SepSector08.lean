import SepClose0800
import SepClose0801
import SepClose0802
import SepClose0810
import SepClose0811
import SepClose0812
import SepClose0820
import SepClose0821
import SepClose0822

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector08 (m n : ℕ) (h : Raw.central 8 m n) : Account 8 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0800
  · exact done0801
  · exact done0802
  · exact done0810
  · exact done0811
  · exact done0812
  · exact done0820
  · exact done0821
  · exact done0822

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector08
