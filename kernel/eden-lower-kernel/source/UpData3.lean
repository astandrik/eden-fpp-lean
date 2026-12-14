import WideLiteral
import Rises
import NumG3
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_3_1_1 := kernelNat% (upB 3 0 1 LatticeNums.g3)
theorem u_3_1_1_eq : u_3_1_1 = upB 3 0 1 LatticeNums.g3 := by decide +kernel
#print axioms u_3_1_1_eq

noncomputable def u_3_1_2 := kernelNat% (upB 3 1 1 LatticeNums.g3)
theorem u_3_1_2_eq : u_3_1_2 = upB 3 1 1 LatticeNums.g3 := by decide +kernel
#print axioms u_3_1_2_eq

noncomputable def u_3_1_3 := kernelNat% (upB 3 2 1 LatticeNums.g3)
theorem u_3_1_3_eq : u_3_1_3 = upB 3 2 1 LatticeNums.g3 := by decide +kernel
#print axioms u_3_1_3_eq

noncomputable def u_3_1_4 := kernelNat% (upB 3 3 1 LatticeNums.g3)
theorem u_3_1_4_eq : u_3_1_4 = upB 3 3 1 LatticeNums.g3 := by decide +kernel
#print axioms u_3_1_4_eq

noncomputable def u_3_2_2 := kernelNat% (upB 3 0 2 LatticeNums.g3)
theorem u_3_2_2_eq : u_3_2_2 = upB 3 0 2 LatticeNums.g3 := by decide +kernel
#print axioms u_3_2_2_eq

noncomputable def u_3_2_3 := kernelNat% (upB 3 1 2 LatticeNums.g3)
theorem u_3_2_3_eq : u_3_2_3 = upB 3 1 2 LatticeNums.g3 := by decide +kernel
#print axioms u_3_2_3_eq

noncomputable def u_3_2_4 := kernelNat% (upB 3 2 2 LatticeNums.g3)
theorem u_3_2_4_eq : u_3_2_4 = upB 3 2 2 LatticeNums.g3 := by decide +kernel
#print axioms u_3_2_4_eq

noncomputable def u_3_3_3 := kernelNat% (upB 3 0 3 LatticeNums.g3)
theorem u_3_3_3_eq : u_3_3_3 = upB 3 0 3 LatticeNums.g3 := by decide +kernel
#print axioms u_3_3_3_eq

noncomputable def u_3_3_4 := kernelNat% (upB 3 1 3 LatticeNums.g3)
theorem u_3_3_4_eq : u_3_3_4 = upB 3 1 3 LatticeNums.g3 := by decide +kernel
#print axioms u_3_3_4_eq

noncomputable def u_3_4_4 := kernelNat% (upB 3 0 4 LatticeNums.g3)
theorem u_3_4_4_eq : u_3_4_4 = upB 3 0 4 LatticeNums.g3 := by decide +kernel
#print axioms u_3_4_4_eq

end Wide.Trace.Saved
