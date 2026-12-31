import Q7RawEvidence
import Q7RawSeedWideTail
import Q7RawSeedLowT2

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxHeartbeats 28000000
set_option maxRecDepth 65000
set_option exponentiation.threshold 300000

theorem evaluateLow2 : spread (highRow 2) footing = vLowT2 := by decide +kernel
theorem evaluateHigh2 : skip (high 2) = vWideTail := by decide +kernel

end EdenQuad.Raw
#print axioms EdenQuad.Raw.evaluateLow2
#print axioms EdenQuad.Raw.evaluateHigh2
