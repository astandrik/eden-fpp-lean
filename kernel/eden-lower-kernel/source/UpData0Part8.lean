import WideLiteral
import Rises
import NumG0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_0_8_8 := kernelNat% (upB 0 0 8 LatticeNums.g0)
theorem u_0_8_8_eq : u_0_8_8 = upB 0 0 8 LatticeNums.g0 := by decide +kernel
#print axioms u_0_8_8_eq

noncomputable def u_0_8_9 := kernelNat% (upB 0 1 8 LatticeNums.g0)
theorem u_0_8_9_eq : u_0_8_9 = upB 0 1 8 LatticeNums.g0 := by decide +kernel
#print axioms u_0_8_9_eq

noncomputable def u_0_8_10 := kernelNat% (upB 0 2 8 LatticeNums.g0)
theorem u_0_8_10_eq : u_0_8_10 = upB 0 2 8 LatticeNums.g0 := by decide +kernel
#print axioms u_0_8_10_eq

noncomputable def u_0_8_11 := kernelNat% (upB 0 3 8 LatticeNums.g0)
theorem u_0_8_11_eq : u_0_8_11 = upB 0 3 8 LatticeNums.g0 := by decide +kernel
#print axioms u_0_8_11_eq

noncomputable def u_0_8_12 := kernelNat% (upB 0 4 8 LatticeNums.g0)
theorem u_0_8_12_eq : u_0_8_12 = upB 0 4 8 LatticeNums.g0 := by decide +kernel
#print axioms u_0_8_12_eq

noncomputable def u_0_8_13 := kernelNat% (upB 0 5 8 LatticeNums.g0)
theorem u_0_8_13_eq : u_0_8_13 = upB 0 5 8 LatticeNums.g0 := by decide +kernel
#print axioms u_0_8_13_eq

end Wide.Trace.Saved
