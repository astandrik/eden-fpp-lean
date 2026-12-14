import WideLiteral
import Rises
import NumG1
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_1_1_1 := kernelNat% (upB 1 0 1 LatticeNums.g1)
theorem u_1_1_1_eq : u_1_1_1 = upB 1 0 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_1_eq

noncomputable def u_1_1_2 := kernelNat% (upB 1 1 1 LatticeNums.g1)
theorem u_1_1_2_eq : u_1_1_2 = upB 1 1 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_2_eq

noncomputable def u_1_1_3 := kernelNat% (upB 1 2 1 LatticeNums.g1)
theorem u_1_1_3_eq : u_1_1_3 = upB 1 2 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_3_eq

noncomputable def u_1_1_4 := kernelNat% (upB 1 3 1 LatticeNums.g1)
theorem u_1_1_4_eq : u_1_1_4 = upB 1 3 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_4_eq

noncomputable def u_1_1_5 := kernelNat% (upB 1 4 1 LatticeNums.g1)
theorem u_1_1_5_eq : u_1_1_5 = upB 1 4 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_5_eq

noncomputable def u_1_1_6 := kernelNat% (upB 1 5 1 LatticeNums.g1)
theorem u_1_1_6_eq : u_1_1_6 = upB 1 5 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_6_eq

noncomputable def u_1_1_7 := kernelNat% (upB 1 6 1 LatticeNums.g1)
theorem u_1_1_7_eq : u_1_1_7 = upB 1 6 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_7_eq

noncomputable def u_1_1_8 := kernelNat% (upB 1 7 1 LatticeNums.g1)
theorem u_1_1_8_eq : u_1_1_8 = upB 1 7 1 LatticeNums.g1 := by decide +kernel
#print axioms u_1_1_8_eq

noncomputable def u_1_2_2 := kernelNat% (upB 1 0 2 LatticeNums.g1)
theorem u_1_2_2_eq : u_1_2_2 = upB 1 0 2 LatticeNums.g1 := by decide +kernel
#print axioms u_1_2_2_eq

noncomputable def u_1_2_3 := kernelNat% (upB 1 1 2 LatticeNums.g1)
theorem u_1_2_3_eq : u_1_2_3 = upB 1 1 2 LatticeNums.g1 := by decide +kernel
#print axioms u_1_2_3_eq

noncomputable def u_1_2_4 := kernelNat% (upB 1 2 2 LatticeNums.g1)
theorem u_1_2_4_eq : u_1_2_4 = upB 1 2 2 LatticeNums.g1 := by decide +kernel
#print axioms u_1_2_4_eq

noncomputable def u_1_2_5 := kernelNat% (upB 1 3 2 LatticeNums.g1)
theorem u_1_2_5_eq : u_1_2_5 = upB 1 3 2 LatticeNums.g1 := by decide +kernel
#print axioms u_1_2_5_eq

noncomputable def u_1_2_6 := kernelNat% (upB 1 4 2 LatticeNums.g1)
theorem u_1_2_6_eq : u_1_2_6 = upB 1 4 2 LatticeNums.g1 := by decide +kernel
#print axioms u_1_2_6_eq

noncomputable def u_1_2_7 := kernelNat% (upB 1 5 2 LatticeNums.g1)
theorem u_1_2_7_eq : u_1_2_7 = upB 1 5 2 LatticeNums.g1 := by decide +kernel
#print axioms u_1_2_7_eq

noncomputable def u_1_2_8 := kernelNat% (upB 1 6 2 LatticeNums.g1)
theorem u_1_2_8_eq : u_1_2_8 = upB 1 6 2 LatticeNums.g1 := by decide +kernel
#print axioms u_1_2_8_eq

noncomputable def u_1_3_3 := kernelNat% (upB 1 0 3 LatticeNums.g1)
theorem u_1_3_3_eq : u_1_3_3 = upB 1 0 3 LatticeNums.g1 := by decide +kernel
#print axioms u_1_3_3_eq

noncomputable def u_1_3_4 := kernelNat% (upB 1 1 3 LatticeNums.g1)
theorem u_1_3_4_eq : u_1_3_4 = upB 1 1 3 LatticeNums.g1 := by decide +kernel
#print axioms u_1_3_4_eq

noncomputable def u_1_3_5 := kernelNat% (upB 1 2 3 LatticeNums.g1)
theorem u_1_3_5_eq : u_1_3_5 = upB 1 2 3 LatticeNums.g1 := by decide +kernel
#print axioms u_1_3_5_eq

noncomputable def u_1_3_6 := kernelNat% (upB 1 3 3 LatticeNums.g1)
theorem u_1_3_6_eq : u_1_3_6 = upB 1 3 3 LatticeNums.g1 := by decide +kernel
#print axioms u_1_3_6_eq

noncomputable def u_1_3_7 := kernelNat% (upB 1 4 3 LatticeNums.g1)
theorem u_1_3_7_eq : u_1_3_7 = upB 1 4 3 LatticeNums.g1 := by decide +kernel
#print axioms u_1_3_7_eq

noncomputable def u_1_3_8 := kernelNat% (upB 1 5 3 LatticeNums.g1)
theorem u_1_3_8_eq : u_1_3_8 = upB 1 5 3 LatticeNums.g1 := by decide +kernel
#print axioms u_1_3_8_eq

noncomputable def u_1_4_4 := kernelNat% (upB 1 0 4 LatticeNums.g1)
theorem u_1_4_4_eq : u_1_4_4 = upB 1 0 4 LatticeNums.g1 := by decide +kernel
#print axioms u_1_4_4_eq

noncomputable def u_1_4_5 := kernelNat% (upB 1 1 4 LatticeNums.g1)
theorem u_1_4_5_eq : u_1_4_5 = upB 1 1 4 LatticeNums.g1 := by decide +kernel
#print axioms u_1_4_5_eq

noncomputable def u_1_4_6 := kernelNat% (upB 1 2 4 LatticeNums.g1)
theorem u_1_4_6_eq : u_1_4_6 = upB 1 2 4 LatticeNums.g1 := by decide +kernel
#print axioms u_1_4_6_eq

noncomputable def u_1_4_7 := kernelNat% (upB 1 3 4 LatticeNums.g1)
theorem u_1_4_7_eq : u_1_4_7 = upB 1 3 4 LatticeNums.g1 := by decide +kernel
#print axioms u_1_4_7_eq

noncomputable def u_1_4_8 := kernelNat% (upB 1 4 4 LatticeNums.g1)
theorem u_1_4_8_eq : u_1_4_8 = upB 1 4 4 LatticeNums.g1 := by decide +kernel
#print axioms u_1_4_8_eq

noncomputable def u_1_5_5 := kernelNat% (upB 1 0 5 LatticeNums.g1)
theorem u_1_5_5_eq : u_1_5_5 = upB 1 0 5 LatticeNums.g1 := by decide +kernel
#print axioms u_1_5_5_eq

noncomputable def u_1_5_6 := kernelNat% (upB 1 1 5 LatticeNums.g1)
theorem u_1_5_6_eq : u_1_5_6 = upB 1 1 5 LatticeNums.g1 := by decide +kernel
#print axioms u_1_5_6_eq

noncomputable def u_1_5_7 := kernelNat% (upB 1 2 5 LatticeNums.g1)
theorem u_1_5_7_eq : u_1_5_7 = upB 1 2 5 LatticeNums.g1 := by decide +kernel
#print axioms u_1_5_7_eq

noncomputable def u_1_5_8 := kernelNat% (upB 1 3 5 LatticeNums.g1)
theorem u_1_5_8_eq : u_1_5_8 = upB 1 3 5 LatticeNums.g1 := by decide +kernel
#print axioms u_1_5_8_eq

noncomputable def u_1_6_6 := kernelNat% (upB 1 0 6 LatticeNums.g1)
theorem u_1_6_6_eq : u_1_6_6 = upB 1 0 6 LatticeNums.g1 := by decide +kernel
#print axioms u_1_6_6_eq

noncomputable def u_1_6_7 := kernelNat% (upB 1 1 6 LatticeNums.g1)
theorem u_1_6_7_eq : u_1_6_7 = upB 1 1 6 LatticeNums.g1 := by decide +kernel
#print axioms u_1_6_7_eq

noncomputable def u_1_6_8 := kernelNat% (upB 1 2 6 LatticeNums.g1)
theorem u_1_6_8_eq : u_1_6_8 = upB 1 2 6 LatticeNums.g1 := by decide +kernel
#print axioms u_1_6_8_eq

noncomputable def u_1_7_7 := kernelNat% (upB 1 0 7 LatticeNums.g1)
theorem u_1_7_7_eq : u_1_7_7 = upB 1 0 7 LatticeNums.g1 := by decide +kernel
#print axioms u_1_7_7_eq

noncomputable def u_1_7_8 := kernelNat% (upB 1 1 7 LatticeNums.g1)
theorem u_1_7_8_eq : u_1_7_8 = upB 1 1 7 LatticeNums.g1 := by decide +kernel
#print axioms u_1_7_8_eq

noncomputable def u_1_8_8 := kernelNat% (upB 1 0 8 LatticeNums.g1)
theorem u_1_8_8_eq : u_1_8_8 = upB 1 0 8 LatticeNums.g1 := by decide +kernel
#print axioms u_1_8_8_eq

end Wide.Trace.Saved
