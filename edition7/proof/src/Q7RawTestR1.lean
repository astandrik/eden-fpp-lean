import Q7RawRproof

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 55000
set_option maxHeartbeats 26000000
set_option exponentiation.threshold 300000

theorem proj1 : stream (high 1) = cacheR1 := by decide +kernel
theorem coverage1 : ∀ i : Fin 17, enough cacheR1 i.val = true := by decide +kernel

end EdenQuad.Raw
#print axioms EdenQuad.Raw.proj1
#print axioms EdenQuad.Raw.coverage1
