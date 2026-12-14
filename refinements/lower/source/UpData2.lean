import WideLiteral
import Rises
import NumG2
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_2_1_1 := kernelNat% (upB 2 0 1 LatticeNums.g2)
theorem u_2_1_1_eq : u_2_1_1 = upB 2 0 1 LatticeNums.g2 := by decide +kernel
#print axioms u_2_1_1_eq

noncomputable def u_2_1_2 := kernelNat% (upB 2 1 1 LatticeNums.g2)
theorem u_2_1_2_eq : u_2_1_2 = upB 2 1 1 LatticeNums.g2 := by decide +kernel
#print axioms u_2_1_2_eq

noncomputable def u_2_1_3 := kernelNat% (upB 2 2 1 LatticeNums.g2)
theorem u_2_1_3_eq : u_2_1_3 = upB 2 2 1 LatticeNums.g2 := by decide +kernel
#print axioms u_2_1_3_eq

noncomputable def u_2_1_4 := kernelNat% (upB 2 3 1 LatticeNums.g2)
theorem u_2_1_4_eq : u_2_1_4 = upB 2 3 1 LatticeNums.g2 := by decide +kernel
#print axioms u_2_1_4_eq

noncomputable def u_2_1_5 := kernelNat% (upB 2 4 1 LatticeNums.g2)
theorem u_2_1_5_eq : u_2_1_5 = upB 2 4 1 LatticeNums.g2 := by decide +kernel
#print axioms u_2_1_5_eq

noncomputable def u_2_2_2 := kernelNat% (upB 2 0 2 LatticeNums.g2)
theorem u_2_2_2_eq : u_2_2_2 = upB 2 0 2 LatticeNums.g2 := by decide +kernel
#print axioms u_2_2_2_eq

noncomputable def u_2_2_3 := kernelNat% (upB 2 1 2 LatticeNums.g2)
theorem u_2_2_3_eq : u_2_2_3 = upB 2 1 2 LatticeNums.g2 := by decide +kernel
#print axioms u_2_2_3_eq

noncomputable def u_2_2_4 := kernelNat% (upB 2 2 2 LatticeNums.g2)
theorem u_2_2_4_eq : u_2_2_4 = upB 2 2 2 LatticeNums.g2 := by decide +kernel
#print axioms u_2_2_4_eq

noncomputable def u_2_2_5 := kernelNat% (upB 2 3 2 LatticeNums.g2)
theorem u_2_2_5_eq : u_2_2_5 = upB 2 3 2 LatticeNums.g2 := by decide +kernel
#print axioms u_2_2_5_eq

noncomputable def u_2_3_3 := kernelNat% (upB 2 0 3 LatticeNums.g2)
theorem u_2_3_3_eq : u_2_3_3 = upB 2 0 3 LatticeNums.g2 := by decide +kernel
#print axioms u_2_3_3_eq

noncomputable def u_2_3_4 := kernelNat% (upB 2 1 3 LatticeNums.g2)
theorem u_2_3_4_eq : u_2_3_4 = upB 2 1 3 LatticeNums.g2 := by decide +kernel
#print axioms u_2_3_4_eq

noncomputable def u_2_3_5 := kernelNat% (upB 2 2 3 LatticeNums.g2)
theorem u_2_3_5_eq : u_2_3_5 = upB 2 2 3 LatticeNums.g2 := by decide +kernel
#print axioms u_2_3_5_eq

noncomputable def u_2_4_4 := kernelNat% (upB 2 0 4 LatticeNums.g2)
theorem u_2_4_4_eq : u_2_4_4 = upB 2 0 4 LatticeNums.g2 := by decide +kernel
#print axioms u_2_4_4_eq

noncomputable def u_2_4_5 := kernelNat% (upB 2 1 4 LatticeNums.g2)
theorem u_2_4_5_eq : u_2_4_5 = upB 2 1 4 LatticeNums.g2 := by decide +kernel
#print axioms u_2_4_5_eq

noncomputable def u_2_5_5 := kernelNat% (upB 2 0 5 LatticeNums.g2)
theorem u_2_5_5_eq : u_2_5_5 = upB 2 0 5 LatticeNums.g2 := by decide +kernel
#print axioms u_2_5_5_eq

end Wide.Trace.Saved
