import WideLiteral
import Rises
import NumG0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_0_9_9 := kernelNat% (upB 0 0 9 LatticeNums.g0)
theorem u_0_9_9_eq : u_0_9_9 = upB 0 0 9 LatticeNums.g0 := by decide +kernel
#print axioms u_0_9_9_eq

noncomputable def u_0_9_10 := kernelNat% (upB 0 1 9 LatticeNums.g0)
theorem u_0_9_10_eq : u_0_9_10 = upB 0 1 9 LatticeNums.g0 := by decide +kernel
#print axioms u_0_9_10_eq

noncomputable def u_0_9_11 := kernelNat% (upB 0 2 9 LatticeNums.g0)
theorem u_0_9_11_eq : u_0_9_11 = upB 0 2 9 LatticeNums.g0 := by decide +kernel
#print axioms u_0_9_11_eq

noncomputable def u_0_9_12 := kernelNat% (upB 0 3 9 LatticeNums.g0)
theorem u_0_9_12_eq : u_0_9_12 = upB 0 3 9 LatticeNums.g0 := by decide +kernel
#print axioms u_0_9_12_eq

noncomputable def u_0_9_13 := kernelNat% (upB 0 4 9 LatticeNums.g0)
theorem u_0_9_13_eq : u_0_9_13 = upB 0 4 9 LatticeNums.g0 := by decide +kernel
#print axioms u_0_9_13_eq

noncomputable def u_0_10_10 := kernelNat% (upB 0 0 10 LatticeNums.g0)
theorem u_0_10_10_eq : u_0_10_10 = upB 0 0 10 LatticeNums.g0 := by decide +kernel
#print axioms u_0_10_10_eq

noncomputable def u_0_10_11 := kernelNat% (upB 0 1 10 LatticeNums.g0)
theorem u_0_10_11_eq : u_0_10_11 = upB 0 1 10 LatticeNums.g0 := by decide +kernel
#print axioms u_0_10_11_eq

noncomputable def u_0_10_12 := kernelNat% (upB 0 2 10 LatticeNums.g0)
theorem u_0_10_12_eq : u_0_10_12 = upB 0 2 10 LatticeNums.g0 := by decide +kernel
#print axioms u_0_10_12_eq

noncomputable def u_0_10_13 := kernelNat% (upB 0 3 10 LatticeNums.g0)
theorem u_0_10_13_eq : u_0_10_13 = upB 0 3 10 LatticeNums.g0 := by decide +kernel
#print axioms u_0_10_13_eq

end Wide.Trace.Saved
