import X6Patterns
import X6Lower166

namespace Signed1184.Shared.R166
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
abbrev cells := Signed1184.Shared.D166.cells
def vectors (_ : ℕ) : ℕ := 0
def credits (_ : ℕ) : ℕ := 0
def input : Screen.Input := ⟨cells,0,vectors,credits⟩
end Signed1184.Shared.R166
#print axioms Signed1184.Shared.R166.input
