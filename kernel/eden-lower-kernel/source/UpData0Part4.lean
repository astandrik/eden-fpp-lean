import WideLiteral
import Rises
import NumG0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_0_4_4 := kernelNat% (upB 0 0 4 LatticeNums.g0)
theorem u_0_4_4_eq : u_0_4_4 = upB 0 0 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_4_eq

noncomputable def u_0_4_5 := kernelNat% (upB 0 1 4 LatticeNums.g0)
theorem u_0_4_5_eq : u_0_4_5 = upB 0 1 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_5_eq

noncomputable def u_0_4_6 := kernelNat% (upB 0 2 4 LatticeNums.g0)
theorem u_0_4_6_eq : u_0_4_6 = upB 0 2 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_6_eq

noncomputable def u_0_4_7 := kernelNat% (upB 0 3 4 LatticeNums.g0)
theorem u_0_4_7_eq : u_0_4_7 = upB 0 3 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_7_eq

noncomputable def u_0_4_8 := kernelNat% (upB 0 4 4 LatticeNums.g0)
theorem u_0_4_8_eq : u_0_4_8 = upB 0 4 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_8_eq

noncomputable def u_0_4_9 := kernelNat% (upB 0 5 4 LatticeNums.g0)
theorem u_0_4_9_eq : u_0_4_9 = upB 0 5 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_9_eq

noncomputable def u_0_4_10 := kernelNat% (upB 0 6 4 LatticeNums.g0)
theorem u_0_4_10_eq : u_0_4_10 = upB 0 6 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_10_eq

noncomputable def u_0_4_11 := kernelNat% (upB 0 7 4 LatticeNums.g0)
theorem u_0_4_11_eq : u_0_4_11 = upB 0 7 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_11_eq

noncomputable def u_0_4_12 := kernelNat% (upB 0 8 4 LatticeNums.g0)
theorem u_0_4_12_eq : u_0_4_12 = upB 0 8 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_12_eq

noncomputable def u_0_4_13 := kernelNat% (upB 0 9 4 LatticeNums.g0)
theorem u_0_4_13_eq : u_0_4_13 = upB 0 9 4 LatticeNums.g0 := by decide +kernel
#print axioms u_0_4_13_eq

end Wide.Trace.Saved
