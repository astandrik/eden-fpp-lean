import WideLiteral
import Rises
import NumG0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_0_7_7 := kernelNat% (upB 0 0 7 LatticeNums.g0)
theorem u_0_7_7_eq : u_0_7_7 = upB 0 0 7 LatticeNums.g0 := by decide +kernel
#print axioms u_0_7_7_eq

noncomputable def u_0_7_8 := kernelNat% (upB 0 1 7 LatticeNums.g0)
theorem u_0_7_8_eq : u_0_7_8 = upB 0 1 7 LatticeNums.g0 := by decide +kernel
#print axioms u_0_7_8_eq

noncomputable def u_0_7_9 := kernelNat% (upB 0 2 7 LatticeNums.g0)
theorem u_0_7_9_eq : u_0_7_9 = upB 0 2 7 LatticeNums.g0 := by decide +kernel
#print axioms u_0_7_9_eq

noncomputable def u_0_7_10 := kernelNat% (upB 0 3 7 LatticeNums.g0)
theorem u_0_7_10_eq : u_0_7_10 = upB 0 3 7 LatticeNums.g0 := by decide +kernel
#print axioms u_0_7_10_eq

noncomputable def u_0_7_11 := kernelNat% (upB 0 4 7 LatticeNums.g0)
theorem u_0_7_11_eq : u_0_7_11 = upB 0 4 7 LatticeNums.g0 := by decide +kernel
#print axioms u_0_7_11_eq

noncomputable def u_0_7_12 := kernelNat% (upB 0 5 7 LatticeNums.g0)
theorem u_0_7_12_eq : u_0_7_12 = upB 0 5 7 LatticeNums.g0 := by decide +kernel
#print axioms u_0_7_12_eq

noncomputable def u_0_7_13 := kernelNat% (upB 0 6 7 LatticeNums.g0)
theorem u_0_7_13_eq : u_0_7_13 = upB 0 6 7 LatticeNums.g0 := by decide +kernel
#print axioms u_0_7_13_eq

end Wide.Trace.Saved
