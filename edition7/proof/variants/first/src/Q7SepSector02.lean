import Q7SepClose0200
import Q7SepClose0201
import Q7SepClose0202
import Q7SepClose0203
import Q7SepClose0210
import Q7SepClose0211
import Q7SepClose0212
import Q7SepClose0213
import Q7SepClose0220
import Q7SepClose0221
import Q7SepClose0222
import Q7SepClose0223
import Q7SepClose0230
import Q7SepClose0231
import Q7SepClose0232
import Q7SepClose0233

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector02 (m n : ℕ) (h : Raw.central 2 m n) : Account 2 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0200
  · exact done0201
  · exact done0202
  · exact done0203
  · exact done0210
  · exact done0211
  · exact done0212
  · exact done0213
  · exact done0220
  · exact done0221
  · exact done0222
  · exact done0223
  · exact done0230
  · exact done0231
  · exact done0232
  · exact done0233

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector02
