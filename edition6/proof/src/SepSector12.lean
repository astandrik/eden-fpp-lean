import SepClose1200
import SepClose1201
import SepClose1202
import SepClose1210
import SepClose1211
import SepClose1212
import SepClose1220
import SepClose1221
import SepClose1222

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector12 (m n : ℕ) (h : Raw.central 12 m n) : Account 12 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done1200
  · exact done1201
  · exact done1202
  · exact done1210
  · exact done1211
  · exact done1212
  · exact done1220
  · exact done1221
  · exact done1222

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector12
