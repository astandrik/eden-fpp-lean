import Q7SepClose1100
import Q7SepClose1101
import Q7SepClose1102
import Q7SepClose1103
import Q7SepClose1110
import Q7SepClose1111
import Q7SepClose1112
import Q7SepClose1113
import Q7SepClose1120
import Q7SepClose1121
import Q7SepClose1122
import Q7SepClose1123
import Q7SepClose1130
import Q7SepClose1131
import Q7SepClose1132
import Q7SepClose1133

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector11 (m n : ℕ) (h : Raw.central 11 m n) : Account 11 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1100
  · exact done1101
  · exact done1102
  · exact done1103
  · exact done1110
  · exact done1111
  · exact done1112
  · exact done1113
  · exact done1120
  · exact done1121
  · exact done1122
  · exact done1123
  · exact done1130
  · exact done1131
  · exact done1132
  · exact done1133

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector11
