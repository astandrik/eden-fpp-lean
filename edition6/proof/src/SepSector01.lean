import SepClose0100
import SepClose0101
import SepClose0102
import SepClose0110
import SepClose0111
import SepClose0112
import SepClose0120
import SepClose0121
import SepClose0122

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector01 (m n : ℕ) (h : Raw.central 1 m n) : Account 1 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0100
  · exact done0101
  · exact done0102
  · exact done0110
  · exact done0111
  · exact done0112
  · exact done0120
  · exact done0121
  · exact done0122

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector01
