import Q7TriClose1200
import Q7TriClose1201
import Q7TriClose1202
import Q7TriClose1203
import Q7TriClose1210
import Q7TriClose1211
import Q7TriClose1212
import Q7TriClose1213
import Q7TriClose1220
import Q7TriClose1221
import Q7TriClose1222
import Q7TriClose1223
import Q7TriClose1230
import Q7TriClose1231
import Q7TriClose1232
import Q7TriClose1233

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector12 (m n : ℕ) (h : Raw.central 12 m n) :
    Claims Tilt.profit Tilt.tilt 12 m n := by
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

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector12
