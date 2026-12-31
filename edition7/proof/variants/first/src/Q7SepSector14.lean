import Q7SepClose1400
import Q7SepClose1401
import Q7SepClose1402
import Q7SepClose1403
import Q7SepClose1410
import Q7SepClose1411
import Q7SepClose1412
import Q7SepClose1413
import Q7SepClose1420
import Q7SepClose1421
import Q7SepClose1422
import Q7SepClose1423
import Q7SepClose1430
import Q7SepClose1431
import Q7SepClose1432
import Q7SepClose1433

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector14 (m n : ℕ) (h : Raw.central 14 m n) : Account 14 m n := by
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

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector14
