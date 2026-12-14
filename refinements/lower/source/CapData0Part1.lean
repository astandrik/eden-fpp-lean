import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_0_1_1 := kernelNat% (groupedB 0 0 1 0 LatticeNums.R1)
theorem b_0_1_1_eq : b_0_1_1 = groupedB 0 0 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_1_eq

noncomputable def b_0_1_2 := kernelNat% (groupedB 0 1 1 0 LatticeNums.R1)
theorem b_0_1_2_eq : b_0_1_2 = groupedB 0 1 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_2_eq

noncomputable def b_0_1_3 := kernelNat% (groupedB 0 2 1 0 LatticeNums.R1)
theorem b_0_1_3_eq : b_0_1_3 = groupedB 0 2 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_3_eq

noncomputable def b_0_1_4 := kernelNat% (groupedB 0 3 1 0 LatticeNums.R1)
theorem b_0_1_4_eq : b_0_1_4 = groupedB 0 3 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_4_eq

noncomputable def b_0_1_5 := kernelNat% (groupedB 0 4 1 0 LatticeNums.R1)
theorem b_0_1_5_eq : b_0_1_5 = groupedB 0 4 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_5_eq

noncomputable def b_0_1_6 := kernelNat% (groupedB 0 5 1 0 LatticeNums.R1)
theorem b_0_1_6_eq : b_0_1_6 = groupedB 0 5 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_6_eq

noncomputable def b_0_1_7 := kernelNat% (groupedB 0 6 1 0 LatticeNums.R1)
theorem b_0_1_7_eq : b_0_1_7 = groupedB 0 6 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_7_eq

noncomputable def b_0_1_8 := kernelNat% (groupedB 0 7 1 0 LatticeNums.R1)
theorem b_0_1_8_eq : b_0_1_8 = groupedB 0 7 1 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_1_8_eq

end Wide.Trace.Saved
