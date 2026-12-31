import Q7RawRproof

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 55000
set_option maxHeartbeats 26000000
set_option exponentiation.threshold 300000

theorem proj0 : stream (high 0) = cacheR0 := by decide +kernel
theorem coverage0 : ∀ i : Fin 17, enough cacheR0 i.val = true := by decide +kernel

end EdenQuad.Raw
#print axioms EdenQuad.Raw.proj0
#print axioms EdenQuad.Raw.coverage0
