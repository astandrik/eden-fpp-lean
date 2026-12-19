import SepClose0000
import SepClose0001
import SepClose0002
import SepClose0011
import SepClose0012
import SepClose0022

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector00 (m n : ℕ) (h : Raw.central 0 m n) : Account 0 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0000
  · exact done0001
  · exact done0002
  · omega
  · exact done0011
  · exact done0012
  · omega
  · omega
  · exact done0022

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector00
