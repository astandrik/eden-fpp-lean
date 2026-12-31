import Q7SepClose0500
import Q7SepClose0501
import Q7SepClose0502
import Q7SepClose0503
import Q7SepClose0510
import Q7SepClose0511
import Q7SepClose0512
import Q7SepClose0513
import Q7SepClose0520
import Q7SepClose0521
import Q7SepClose0522
import Q7SepClose0523
import Q7SepClose0530
import Q7SepClose0531
import Q7SepClose0532
import Q7SepClose0533

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem sector05 (m n : ℕ) (h : Raw.central 5 m n) : Account 5 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0500
  · exact done0501
  · exact done0502
  · exact done0503
  · exact done0510
  · exact done0511
  · exact done0512
  · exact done0513
  · exact done0520
  · exact done0521
  · exact done0522
  · exact done0523
  · exact done0530
  · exact done0531
  · exact done0532
  · exact done0533

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.sector05
