import Q7SepClose0900
import Q7SepClose0901
import Q7SepClose0902
import Q7SepClose0903
import Q7SepClose0910
import Q7SepClose0911
import Q7SepClose0912
import Q7SepClose0913
import Q7SepClose0920
import Q7SepClose0921
import Q7SepClose0922
import Q7SepClose0923
import Q7SepClose0930
import Q7SepClose0931
import Q7SepClose0932
import Q7SepClose0933

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector09 (m n : ℕ) (h : Raw.central 9 m n) : Account 9 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0900
  · exact done0901
  · exact done0902
  · exact done0903
  · exact done0910
  · exact done0911
  · exact done0912
  · exact done0913
  · exact done0920
  · exact done0921
  · exact done0922
  · exact done0923
  · exact done0930
  · exact done0931
  · exact done0932
  · exact done0933

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector09
