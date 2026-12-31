import Q7SepClose0800
import Q7SepClose0801
import Q7SepClose0802
import Q7SepClose0803
import Q7SepClose0810
import Q7SepClose0811
import Q7SepClose0812
import Q7SepClose0813
import Q7SepClose0820
import Q7SepClose0821
import Q7SepClose0822
import Q7SepClose0823
import Q7SepClose0830
import Q7SepClose0831
import Q7SepClose0832
import Q7SepClose0833

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector08 (m n : ℕ) (h : Raw.central 8 m n) : Account 8 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0800
  · exact done0801
  · exact done0802
  · exact done0803
  · exact done0810
  · exact done0811
  · exact done0812
  · exact done0813
  · exact done0820
  · exact done0821
  · exact done0822
  · exact done0823
  · exact done0830
  · exact done0831
  · exact done0832
  · exact done0833

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector08
