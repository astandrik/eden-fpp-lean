import WideLiteral
import Rises
import NumG5
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_5_2_2 := kernelNat% (upB 5 0 2 LatticeNums.g5)
theorem u_5_2_2_eq : u_5_2_2 = upB 5 0 2 LatticeNums.g5 := by decide +kernel
#print axioms u_5_2_2_eq

noncomputable def u_5_2_3 := kernelNat% (upB 5 1 2 LatticeNums.g5)
theorem u_5_2_3_eq : u_5_2_3 = upB 5 1 2 LatticeNums.g5 := by decide +kernel
#print axioms u_5_2_3_eq

end Wide.Trace.Saved
