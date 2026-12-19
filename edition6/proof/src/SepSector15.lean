import SepClose1500
import SepClose1501
import SepClose1502
import SepClose1510
import SepClose1511
import SepClose1512
import SepClose1520
import SepClose1521
import SepClose1522

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector15 (m n : ℕ) (h : Raw.central 15 m n) : Account 15 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done1500
  · exact done1501
  · exact done1502
  · exact done1510
  · exact done1511
  · exact done1512
  · exact done1520
  · exact done1521
  · exact done1522

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector15
