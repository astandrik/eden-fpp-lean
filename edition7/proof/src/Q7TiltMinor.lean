import Q7TriInputs
import Q7TiltBasic

namespace EdenQuad.Tilt
set_option autoImplicit false

theorem data_ok : Tri.DataOK profit tilt :=
  ⟨profit_cap,profit_zero,tilt_cap⟩

end EdenQuad.Tilt
#check EdenQuad.Tilt.data_ok
#print axioms EdenQuad.Tilt.data_ok
