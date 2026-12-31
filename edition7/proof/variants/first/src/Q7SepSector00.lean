import Q7SepClose0000
import Q7SepClose0001
import Q7SepClose0002
import Q7SepClose0003
import Q7SepClose0011
import Q7SepClose0012
import Q7SepClose0013
import Q7SepClose0022
import Q7SepClose0023
import Q7SepClose0033

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector00 (m n : ℕ) (h : Raw.central 0 m n) : Account 0 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0000
  · exact done0001
  · exact done0002
  · exact done0003
  · omega
  · exact done0011
  · exact done0012
  · exact done0013
  · omega
  · omega
  · exact done0022
  · exact done0023
  · omega
  · omega
  · omega
  · exact done0033

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector00
