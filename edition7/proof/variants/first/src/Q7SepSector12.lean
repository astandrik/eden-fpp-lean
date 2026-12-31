import Q7SepClose1200
import Q7SepClose1201
import Q7SepClose1202
import Q7SepClose1203
import Q7SepClose1210
import Q7SepClose1211
import Q7SepClose1212
import Q7SepClose1213
import Q7SepClose1220
import Q7SepClose1221
import Q7SepClose1222
import Q7SepClose1223
import Q7SepClose1230
import Q7SepClose1231
import Q7SepClose1232
import Q7SepClose1233

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector12 (m n : ℕ) (h : Raw.central 12 m n) : Account 12 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1200
  · exact done1201
  · exact done1202
  · exact done1203
  · exact done1210
  · exact done1211
  · exact done1212
  · exact done1213
  · exact done1220
  · exact done1221
  · exact done1222
  · exact done1223
  · exact done1230
  · exact done1231
  · exact done1232
  · exact done1233

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector12
