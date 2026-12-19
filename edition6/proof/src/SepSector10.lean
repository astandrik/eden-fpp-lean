import SepClose1000
import SepClose1001
import SepClose1002
import SepClose1010
import SepClose1011
import SepClose1012
import SepClose1020
import SepClose1021
import SepClose1022

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector10 (m n : ℕ) (h : Raw.central 10 m n) : Account 10 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done1000
  · exact done1001
  · exact done1002
  · exact done1010
  · exact done1011
  · exact done1012
  · exact done1020
  · exact done1021
  · exact done1022

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector10
