import Q7SepClose0600
import Q7SepClose0601
import Q7SepClose0602
import Q7SepClose0603
import Q7SepClose0610
import Q7SepClose0611
import Q7SepClose0612
import Q7SepClose0613
import Q7SepClose0620
import Q7SepClose0621
import Q7SepClose0622
import Q7SepClose0623
import Q7SepClose0630
import Q7SepClose0631
import Q7SepClose0632
import Q7SepClose0633

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector06 (m n : ℕ) (h : Raw.central 6 m n) : Account 6 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0600
  · exact done0601
  · exact done0602
  · exact done0603
  · exact done0610
  · exact done0611
  · exact done0612
  · exact done0613
  · exact done0620
  · exact done0621
  · exact done0622
  · exact done0623
  · exact done0630
  · exact done0631
  · exact done0632
  · exact done0633

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector06
