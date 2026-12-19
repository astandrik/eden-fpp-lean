import SepClose1600
import SepClose1601
import SepClose1602

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem sector16 (m n : ℕ) (h : Raw.central 16 m n) : Account 16 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 by omega) with rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl
  · exact done1600
  · exact done1601
  · exact done1602
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega

end EdenTri.GridFee
#print axioms EdenTri.GridFee.sector16
