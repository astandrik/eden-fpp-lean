import SepClose1300
import SepClose1301
import SepClose1302
import SepClose1310
import SepClose1311
import SepClose1312
import SepClose1320
import SepClose1321
import SepClose1322

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector13 (m n : ℕ) (h : Raw.central 13 m n) : Account 13 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done1300
  · exact done1301
  · exact done1302
  · exact done1310
  · exact done1311
  · exact done1312
  · exact done1320
  · exact done1321
  · exact done1322

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector13
