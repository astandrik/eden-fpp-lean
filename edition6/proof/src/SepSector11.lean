import SepClose1100
import SepClose1101
import SepClose1102
import SepClose1110
import SepClose1111
import SepClose1112
import SepClose1120
import SepClose1121
import SepClose1122

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector11 (m n : ℕ) (h : Raw.central 11 m n) : Account 11 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done1100
  · exact done1101
  · exact done1102
  · exact done1110
  · exact done1111
  · exact done1112
  · exact done1120
  · exact done1121
  · exact done1122

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector11
