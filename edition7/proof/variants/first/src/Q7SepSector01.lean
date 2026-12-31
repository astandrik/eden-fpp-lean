import Q7SepClose0100
import Q7SepClose0101
import Q7SepClose0102
import Q7SepClose0103
import Q7SepClose0110
import Q7SepClose0111
import Q7SepClose0112
import Q7SepClose0113
import Q7SepClose0120
import Q7SepClose0121
import Q7SepClose0122
import Q7SepClose0123
import Q7SepClose0130
import Q7SepClose0131
import Q7SepClose0132
import Q7SepClose0133

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector01 (m n : ℕ) (h : Raw.central 1 m n) : Account 1 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0100
  · exact done0101
  · exact done0102
  · exact done0103
  · exact done0110
  · exact done0111
  · exact done0112
  · exact done0113
  · exact done0120
  · exact done0121
  · exact done0122
  · exact done0123
  · exact done0130
  · exact done0131
  · exact done0132
  · exact done0133

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector01
