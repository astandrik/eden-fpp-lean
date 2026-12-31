import Q7SepClose1300
import Q7SepClose1301
import Q7SepClose1302
import Q7SepClose1303
import Q7SepClose1310
import Q7SepClose1311
import Q7SepClose1312
import Q7SepClose1313
import Q7SepClose1320
import Q7SepClose1321
import Q7SepClose1322
import Q7SepClose1323
import Q7SepClose1330
import Q7SepClose1331
import Q7SepClose1332
import Q7SepClose1333

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector13 (m n : ℕ) (h : Raw.central 13 m n) : Account 13 m n := by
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

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector13
