import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_4_1_1 := kernelNat% (groupedB 4 0 1 0 LatticeNums.R5)
theorem b_4_1_1_eq : b_4_1_1 = groupedB 4 0 1 0 LatticeNums.R5 := by decide +kernel
#print axioms b_4_1_1_eq

noncomputable def b_4_1_2 := kernelNat% (groupedB 4 1 1 0 LatticeNums.R5)
theorem b_4_1_2_eq : b_4_1_2 = groupedB 4 1 1 0 LatticeNums.R5 := by decide +kernel
#print axioms b_4_1_2_eq

noncomputable def b_4_1_3 := kernelNat% (groupedB 4 2 1 0 LatticeNums.R5)
theorem b_4_1_3_eq : b_4_1_3 = groupedB 4 2 1 0 LatticeNums.R5 := by decide +kernel
#print axioms b_4_1_3_eq

noncomputable def b_4_2_2 := kernelNat% (groupedB 4 0 2 0 LatticeNums.R5)
theorem b_4_2_2_eq : b_4_2_2 = groupedB 4 0 2 0 LatticeNums.R5 := by decide +kernel
#print axioms b_4_2_2_eq

noncomputable def b_4_2_3 := kernelNat% (groupedB 4 1 2 0 LatticeNums.R5)
theorem b_4_2_3_eq : b_4_2_3 = groupedB 4 1 2 0 LatticeNums.R5 := by decide +kernel
#print axioms b_4_2_3_eq

end Wide.Trace.Saved
