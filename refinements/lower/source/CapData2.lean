import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_2_1_1 := kernelNat% (groupedB 2 0 1 0 LatticeNums.R3)
theorem b_2_1_1_eq : b_2_1_1 = groupedB 2 0 1 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_1_1_eq

noncomputable def b_2_1_2 := kernelNat% (groupedB 2 1 1 0 LatticeNums.R3)
theorem b_2_1_2_eq : b_2_1_2 = groupedB 2 1 1 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_1_2_eq

noncomputable def b_2_1_3 := kernelNat% (groupedB 2 2 1 0 LatticeNums.R3)
theorem b_2_1_3_eq : b_2_1_3 = groupedB 2 2 1 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_1_3_eq

noncomputable def b_2_1_4 := kernelNat% (groupedB 2 3 1 0 LatticeNums.R3)
theorem b_2_1_4_eq : b_2_1_4 = groupedB 2 3 1 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_1_4_eq

noncomputable def b_2_2_2 := kernelNat% (groupedB 2 0 2 0 LatticeNums.R3)
theorem b_2_2_2_eq : b_2_2_2 = groupedB 2 0 2 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_2_2_eq

noncomputable def b_2_2_3 := kernelNat% (groupedB 2 1 2 0 LatticeNums.R3)
theorem b_2_2_3_eq : b_2_2_3 = groupedB 2 1 2 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_2_3_eq

noncomputable def b_2_2_4 := kernelNat% (groupedB 2 2 2 0 LatticeNums.R3)
theorem b_2_2_4_eq : b_2_2_4 = groupedB 2 2 2 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_2_4_eq

noncomputable def b_2_3_3 := kernelNat% (groupedB 2 0 3 0 LatticeNums.R3)
theorem b_2_3_3_eq : b_2_3_3 = groupedB 2 0 3 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_3_3_eq

noncomputable def b_2_3_4 := kernelNat% (groupedB 2 1 3 0 LatticeNums.R3)
theorem b_2_3_4_eq : b_2_3_4 = groupedB 2 1 3 0 LatticeNums.R3 := by decide +kernel
#print axioms b_2_3_4_eq

end Wide.Trace.Saved
