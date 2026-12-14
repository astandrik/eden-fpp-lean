import WideLiteral
import Rises
import NumG0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_0_6_6 := kernelNat% (upB 0 0 6 LatticeNums.g0)
theorem u_0_6_6_eq : u_0_6_6 = upB 0 0 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_6_eq

noncomputable def u_0_6_7 := kernelNat% (upB 0 1 6 LatticeNums.g0)
theorem u_0_6_7_eq : u_0_6_7 = upB 0 1 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_7_eq

noncomputable def u_0_6_8 := kernelNat% (upB 0 2 6 LatticeNums.g0)
theorem u_0_6_8_eq : u_0_6_8 = upB 0 2 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_8_eq

noncomputable def u_0_6_9 := kernelNat% (upB 0 3 6 LatticeNums.g0)
theorem u_0_6_9_eq : u_0_6_9 = upB 0 3 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_9_eq

noncomputable def u_0_6_10 := kernelNat% (upB 0 4 6 LatticeNums.g0)
theorem u_0_6_10_eq : u_0_6_10 = upB 0 4 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_10_eq

noncomputable def u_0_6_11 := kernelNat% (upB 0 5 6 LatticeNums.g0)
theorem u_0_6_11_eq : u_0_6_11 = upB 0 5 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_11_eq

noncomputable def u_0_6_12 := kernelNat% (upB 0 6 6 LatticeNums.g0)
theorem u_0_6_12_eq : u_0_6_12 = upB 0 6 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_12_eq

noncomputable def u_0_6_13 := kernelNat% (upB 0 7 6 LatticeNums.g0)
theorem u_0_6_13_eq : u_0_6_13 = upB 0 7 6 LatticeNums.g0 := by decide +kernel
#print axioms u_0_6_13_eq

end Wide.Trace.Saved
