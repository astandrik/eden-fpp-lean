import Q7RawValidE0
import Q7RawValidE1
import Q7RawValidE2
import Q7RawValidE3
import Q7RawValidA0
import Q7RawValidA1
import Q7RawValidA2
import Q7RawValidA3
import Q7RawValidV0
import Q7RawValidV1
import Q7RawValidV2
import Q7RawValidV3
import Q7RawValidV4
import Q7RawValidV5
import Q7RawValidV6
import Q7RawValidV7

/-! Close all equalities for the common compressed contact arrays. -/
namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 4500000

theorem verifiedE : GoodE cache := by
  intro m lo
  interval_cases m
  · exact boundE0
  · exact boundE1
  · exact boundE2
  · exact boundE3

theorem verifiedA : GoodA cache := by
  intro m lo
  interval_cases m
  · exact boundA0
  · exact boundA1
  · exact boundA2
  · exact boundA3

theorem verifiedV : GoodV cache := by
  intro m lo
  interval_cases m
  · exact boundV0
  · exact boundV1
  · exact boundV2
  · exact boundV3
  · exact boundV4
  · exact boundV5
  · exact boundV6
  · exact boundV7

theorem exact_all (d m n : ℕ) (hd : central d m n) : ExactFast d m n :=
  exact_from_tables verifiedE verifiedA right_ok verifiedV hd

end EdenQuad.Raw
#print axioms EdenQuad.Raw.verifiedE
#print axioms EdenQuad.Raw.verifiedA
#print axioms EdenQuad.Raw.verifiedV
#print axioms EdenQuad.Raw.exact_all
