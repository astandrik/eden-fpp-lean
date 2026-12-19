import SepClose0200
import SepClose0201
import SepClose0202
import SepClose0210
import SepClose0211
import SepClose0212
import SepClose0220
import SepClose0221
import SepClose0222

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector02 (m n : ℕ) (h : Raw.central 2 m n) : Account 2 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0200
  · exact done0201
  · exact done0202
  · exact done0210
  · exact done0211
  · exact done0212
  · exact done0220
  · exact done0221
  · exact done0222

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector02
