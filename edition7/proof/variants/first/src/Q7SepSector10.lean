import Q7SepClose1000
import Q7SepClose1001
import Q7SepClose1002
import Q7SepClose1003
import Q7SepClose1010
import Q7SepClose1011
import Q7SepClose1012
import Q7SepClose1013
import Q7SepClose1020
import Q7SepClose1021
import Q7SepClose1022
import Q7SepClose1023
import Q7SepClose1030
import Q7SepClose1031
import Q7SepClose1032
import Q7SepClose1033

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector10 (m n : ℕ) (h : Raw.central 10 m n) : Account 10 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1000
  · exact done1001
  · exact done1002
  · exact done1003
  · exact done1010
  · exact done1011
  · exact done1012
  · exact done1013
  · exact done1020
  · exact done1021
  · exact done1022
  · exact done1023
  · exact done1030
  · exact done1031
  · exact done1032
  · exact done1033

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector10
