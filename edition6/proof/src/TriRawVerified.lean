import TriRawValidE0
import TriRawValidE1
import TriRawValidE2
import TriRawValidA0
import TriRawValidA1
import TriRawValidA2
import TriRawValidV0
import TriRawValidV1
import TriRawValidV2
import TriRawValidV3
import TriRawValidV4
import TriRawValidV5

/-! Close all equalities for the common compressed contact arrays. -/
namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 4500000

theorem verifiedE : GoodE cache := by
  intro m lo
  interval_cases m
  · exact boundE0
  · exact boundE1
  · exact boundE2

theorem verifiedA : GoodA cache := by
  intro m lo
  interval_cases m
  · exact boundA0
  · exact boundA1
  · exact boundA2

theorem verifiedV : GoodV cache := by
  intro m lo
  interval_cases m
  · exact boundV0
  · exact boundV1
  · exact boundV2
  · exact boundV3
  · exact boundV4
  · exact boundV5

theorem exact_all (d m n : ℕ) (hd : central d m n) : ExactFast d m n :=
  exact_from_tables verifiedE verifiedA right_ok verifiedV hd

end EdenTri.Raw
#print axioms EdenTri.Raw.verifiedE
#print axioms EdenTri.Raw.verifiedA
#print axioms EdenTri.Raw.verifiedV
#print axioms EdenTri.Raw.exact_all
