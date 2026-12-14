import WideLiteral
import Rises
import NumG0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_0_11_11 := kernelNat% (upB 0 0 11 LatticeNums.g0)
theorem u_0_11_11_eq : u_0_11_11 = upB 0 0 11 LatticeNums.g0 := by decide +kernel
#print axioms u_0_11_11_eq

noncomputable def u_0_11_12 := kernelNat% (upB 0 1 11 LatticeNums.g0)
theorem u_0_11_12_eq : u_0_11_12 = upB 0 1 11 LatticeNums.g0 := by decide +kernel
#print axioms u_0_11_12_eq

noncomputable def u_0_11_13 := kernelNat% (upB 0 2 11 LatticeNums.g0)
theorem u_0_11_13_eq : u_0_11_13 = upB 0 2 11 LatticeNums.g0 := by decide +kernel
#print axioms u_0_11_13_eq

noncomputable def u_0_12_12 := kernelNat% (upB 0 0 12 LatticeNums.g0)
theorem u_0_12_12_eq : u_0_12_12 = upB 0 0 12 LatticeNums.g0 := by decide +kernel
#print axioms u_0_12_12_eq

noncomputable def u_0_12_13 := kernelNat% (upB 0 1 12 LatticeNums.g0)
theorem u_0_12_13_eq : u_0_12_13 = upB 0 1 12 LatticeNums.g0 := by decide +kernel
#print axioms u_0_12_13_eq

noncomputable def u_0_13_13 := kernelNat% (upB 0 0 13 LatticeNums.g0)
theorem u_0_13_13_eq : u_0_13_13 = upB 0 0 13 LatticeNums.g0 := by decide +kernel
#print axioms u_0_13_13_eq

end Wide.Trace.Saved
