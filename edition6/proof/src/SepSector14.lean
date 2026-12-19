import SepClose1400
import SepClose1401
import SepClose1402
import SepClose1410
import SepClose1411
import SepClose1412
import SepClose1420
import SepClose1421
import SepClose1422

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector14 (m n : ℕ) (h : Raw.central 14 m n) : Account 14 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done1400
  · exact done1401
  · exact done1402
  · exact done1410
  · exact done1411
  · exact done1412
  · exact done1420
  · exact done1421
  · exact done1422

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector14
