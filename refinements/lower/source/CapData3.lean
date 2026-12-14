import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_3_1_1 := kernelNat% (groupedB 3 0 1 0 LatticeNums.R4)
theorem b_3_1_1_eq : b_3_1_1 = groupedB 3 0 1 0 LatticeNums.R4 := by decide +kernel
#print axioms b_3_1_1_eq

noncomputable def b_3_1_2 := kernelNat% (groupedB 3 1 1 0 LatticeNums.R4)
theorem b_3_1_2_eq : b_3_1_2 = groupedB 3 1 1 0 LatticeNums.R4 := by decide +kernel
#print axioms b_3_1_2_eq

noncomputable def b_3_1_3 := kernelNat% (groupedB 3 2 1 0 LatticeNums.R4)
theorem b_3_1_3_eq : b_3_1_3 = groupedB 3 2 1 0 LatticeNums.R4 := by decide +kernel
#print axioms b_3_1_3_eq

noncomputable def b_3_2_2 := kernelNat% (groupedB 3 0 2 0 LatticeNums.R4)
theorem b_3_2_2_eq : b_3_2_2 = groupedB 3 0 2 0 LatticeNums.R4 := by decide +kernel
#print axioms b_3_2_2_eq

noncomputable def b_3_2_3 := kernelNat% (groupedB 3 1 2 0 LatticeNums.R4)
theorem b_3_2_3_eq : b_3_2_3 = groupedB 3 1 2 0 LatticeNums.R4 := by decide +kernel
#print axioms b_3_2_3_eq

end Wide.Trace.Saved
