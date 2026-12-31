import Q7TriClose1600
import Q7TriClose1601
import Q7TriClose1602
import Q7TriClose1603

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector16 (m n : ℕ) (h : Raw.central 16 m n) :
    Claims Tilt.profit Tilt.tilt 16 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1600
  · exact done1601
  · exact done1602
  · exact done1603
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector16
