import SepClose0900
import SepClose0901
import SepClose0902
import SepClose0910
import SepClose0911
import SepClose0912
import SepClose0920
import SepClose0921
import SepClose0922

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector09 (m n : ℕ) (h : Raw.central 9 m n) : Account 9 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done0900
  · exact done0901
  · exact done0902
  · exact done0910
  · exact done0911
  · exact done0912
  · exact done0920
  · exact done0921
  · exact done0922

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector09
