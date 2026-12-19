import X6Stones
import X6BookComplete
import X6Snapshot

namespace Raw1184.Stone
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000

theorem valid : Signed1184.Poly.Valid 0 828 (interpreted book) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.valid up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel
end Raw1184.Stone
#print axioms Raw1184.Stone.valid
