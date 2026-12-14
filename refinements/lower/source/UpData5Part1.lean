import WideLiteral
import Rises
import NumG5
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_5_1_1 := kernelNat% (upB 5 0 1 LatticeNums.g5)
theorem u_5_1_1_eq : u_5_1_1 = upB 5 0 1 LatticeNums.g5 := by decide +kernel
#print axioms u_5_1_1_eq

noncomputable def u_5_1_2 := kernelNat% (upB 5 1 1 LatticeNums.g5)
theorem u_5_1_2_eq : u_5_1_2 = upB 5 1 1 LatticeNums.g5 := by decide +kernel
#print axioms u_5_1_2_eq

noncomputable def u_5_1_3 := kernelNat% (upB 5 2 1 LatticeNums.g5)
theorem u_5_1_3_eq : u_5_1_3 = upB 5 2 1 LatticeNums.g5 := by decide +kernel
#print axioms u_5_1_3_eq

end Wide.Trace.Saved
