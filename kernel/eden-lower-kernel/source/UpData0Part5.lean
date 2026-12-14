import WideLiteral
import Rises
import NumG0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_0_5_5 := kernelNat% (upB 0 0 5 LatticeNums.g0)
theorem u_0_5_5_eq : u_0_5_5 = upB 0 0 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_5_eq

noncomputable def u_0_5_6 := kernelNat% (upB 0 1 5 LatticeNums.g0)
theorem u_0_5_6_eq : u_0_5_6 = upB 0 1 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_6_eq

noncomputable def u_0_5_7 := kernelNat% (upB 0 2 5 LatticeNums.g0)
theorem u_0_5_7_eq : u_0_5_7 = upB 0 2 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_7_eq

noncomputable def u_0_5_8 := kernelNat% (upB 0 3 5 LatticeNums.g0)
theorem u_0_5_8_eq : u_0_5_8 = upB 0 3 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_8_eq

noncomputable def u_0_5_9 := kernelNat% (upB 0 4 5 LatticeNums.g0)
theorem u_0_5_9_eq : u_0_5_9 = upB 0 4 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_9_eq

noncomputable def u_0_5_10 := kernelNat% (upB 0 5 5 LatticeNums.g0)
theorem u_0_5_10_eq : u_0_5_10 = upB 0 5 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_10_eq

noncomputable def u_0_5_11 := kernelNat% (upB 0 6 5 LatticeNums.g0)
theorem u_0_5_11_eq : u_0_5_11 = upB 0 6 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_11_eq

noncomputable def u_0_5_12 := kernelNat% (upB 0 7 5 LatticeNums.g0)
theorem u_0_5_12_eq : u_0_5_12 = upB 0 7 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_12_eq

noncomputable def u_0_5_13 := kernelNat% (upB 0 8 5 LatticeNums.g0)
theorem u_0_5_13_eq : u_0_5_13 = upB 0 8 5 LatticeNums.g0 := by decide +kernel
#print axioms u_0_5_13_eq

end Wide.Trace.Saved
