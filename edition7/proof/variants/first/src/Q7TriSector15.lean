import Q7TriClose1500
import Q7TriClose1501
import Q7TriClose1502
import Q7TriClose1503
import Q7TriClose1510
import Q7TriClose1511
import Q7TriClose1512
import Q7TriClose1513
import Q7TriClose1520
import Q7TriClose1521
import Q7TriClose1522
import Q7TriClose1523
import Q7TriClose1530
import Q7TriClose1531
import Q7TriClose1532
import Q7TriClose1533

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector15 (m n : ℕ) (h : Raw.central 15 m n) :
    Claims Tilt.profit Tilt.tilt 15 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1500
  · exact done1501
  · exact done1502
  · exact done1503
  · exact done1510
  · exact done1511
  · exact done1512
  · exact done1513
  · exact done1520
  · exact done1521
  · exact done1522
  · exact done1523
  · exact done1530
  · exact done1531
  · exact done1532
  · exact done1533

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector15
