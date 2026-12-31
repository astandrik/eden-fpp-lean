import Q7TriClose1400
import Q7TriClose1401
import Q7TriClose1402
import Q7TriClose1403
import Q7TriClose1410
import Q7TriClose1411
import Q7TriClose1412
import Q7TriClose1413
import Q7TriClose1420
import Q7TriClose1421
import Q7TriClose1422
import Q7TriClose1423
import Q7TriClose1430
import Q7TriClose1431
import Q7TriClose1432
import Q7TriClose1433

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector14 (m n : ℕ) (h : Raw.central 14 m n) :
    Claims Tilt.profit Tilt.tilt 14 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1400
  · exact done1401
  · exact done1402
  · exact done1403
  · exact done1410
  · exact done1411
  · exact done1412
  · exact done1413
  · exact done1420
  · exact done1421
  · exact done1422
  · exact done1423
  · exact done1430
  · exact done1431
  · exact done1432
  · exact done1433

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector14
