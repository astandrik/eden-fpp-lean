import Q7TriClose1300
import Q7TriClose1301
import Q7TriClose1302
import Q7TriClose1303
import Q7TriClose1310
import Q7TriClose1311
import Q7TriClose1312
import Q7TriClose1313
import Q7TriClose1320
import Q7TriClose1321
import Q7TriClose1322
import Q7TriClose1323
import Q7TriClose1330
import Q7TriClose1331
import Q7TriClose1332
import Q7TriClose1333

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector13 (m n : ℕ) (h : Raw.central 13 m n) :
    Claims Tilt.profit Tilt.tilt 13 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1300
  · exact done1301
  · exact done1302
  · exact done1303
  · exact done1310
  · exact done1311
  · exact done1312
  · exact done1313
  · exact done1320
  · exact done1321
  · exact done1322
  · exact done1323
  · exact done1330
  · exact done1331
  · exact done1332
  · exact done1333

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector13
