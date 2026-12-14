import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_1_1_1 := kernelNat% (groupedB 1 0 1 0 LatticeNums.R2)
theorem b_1_1_1_eq : b_1_1_1 = groupedB 1 0 1 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_1_1_eq

noncomputable def b_1_1_2 := kernelNat% (groupedB 1 1 1 0 LatticeNums.R2)
theorem b_1_1_2_eq : b_1_1_2 = groupedB 1 1 1 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_1_2_eq

noncomputable def b_1_1_3 := kernelNat% (groupedB 1 2 1 0 LatticeNums.R2)
theorem b_1_1_3_eq : b_1_1_3 = groupedB 1 2 1 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_1_3_eq

noncomputable def b_1_1_4 := kernelNat% (groupedB 1 3 1 0 LatticeNums.R2)
theorem b_1_1_4_eq : b_1_1_4 = groupedB 1 3 1 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_1_4_eq

noncomputable def b_1_1_5 := kernelNat% (groupedB 1 4 1 0 LatticeNums.R2)
theorem b_1_1_5_eq : b_1_1_5 = groupedB 1 4 1 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_1_5_eq

noncomputable def b_1_2_2 := kernelNat% (groupedB 1 0 2 0 LatticeNums.R2)
theorem b_1_2_2_eq : b_1_2_2 = groupedB 1 0 2 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_2_2_eq

noncomputable def b_1_2_3 := kernelNat% (groupedB 1 1 2 0 LatticeNums.R2)
theorem b_1_2_3_eq : b_1_2_3 = groupedB 1 1 2 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_2_3_eq

noncomputable def b_1_2_4 := kernelNat% (groupedB 1 2 2 0 LatticeNums.R2)
theorem b_1_2_4_eq : b_1_2_4 = groupedB 1 2 2 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_2_4_eq

noncomputable def b_1_2_5 := kernelNat% (groupedB 1 3 2 0 LatticeNums.R2)
theorem b_1_2_5_eq : b_1_2_5 = groupedB 1 3 2 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_2_5_eq

noncomputable def b_1_3_3 := kernelNat% (groupedB 1 0 3 0 LatticeNums.R2)
theorem b_1_3_3_eq : b_1_3_3 = groupedB 1 0 3 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_3_3_eq

noncomputable def b_1_3_4 := kernelNat% (groupedB 1 1 3 0 LatticeNums.R2)
theorem b_1_3_4_eq : b_1_3_4 = groupedB 1 1 3 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_3_4_eq

noncomputable def b_1_3_5 := kernelNat% (groupedB 1 2 3 0 LatticeNums.R2)
theorem b_1_3_5_eq : b_1_3_5 = groupedB 1 2 3 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_3_5_eq

noncomputable def b_1_4_4 := kernelNat% (groupedB 1 0 4 0 LatticeNums.R2)
theorem b_1_4_4_eq : b_1_4_4 = groupedB 1 0 4 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_4_4_eq

noncomputable def b_1_4_5 := kernelNat% (groupedB 1 1 4 0 LatticeNums.R2)
theorem b_1_4_5_eq : b_1_4_5 = groupedB 1 1 4 0 LatticeNums.R2 := by decide +kernel
#print axioms b_1_4_5_eq

end Wide.Trace.Saved
