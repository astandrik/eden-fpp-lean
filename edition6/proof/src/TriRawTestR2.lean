import TriRawRproof

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 55000
set_option maxHeartbeats 26000000
set_option exponentiation.threshold 300000

theorem proj2 : stream (high 2) = cacheR2 := by decide +kernel
theorem coverage2 : ∀ i : Fin 17, enough cacheR2 i.val = true := by decide +kernel

end EdenTri.Raw
#print axioms EdenTri.Raw.proj2
#print axioms EdenTri.Raw.coverage2
