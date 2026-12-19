import SepClose0500
import SepClose0501
import SepClose0502
import SepClose0510
import SepClose0511
import SepClose0512
import SepClose0520
import SepClose0521
import SepClose0522

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector05 (m n : ℕ) (h : Raw.central 5 m n) : Account 5 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0500
  · exact done0501
  · exact done0502
  · exact done0510
  · exact done0511
  · exact done0512
  · exact done0520
  · exact done0521
  · exact done0522

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector05
