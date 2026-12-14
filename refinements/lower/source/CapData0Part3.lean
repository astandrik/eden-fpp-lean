import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_0_3_3 := kernelNat% (groupedB 0 0 3 0 LatticeNums.R1)
theorem b_0_3_3_eq : b_0_3_3 = groupedB 0 0 3 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_3_3_eq

noncomputable def b_0_3_4 := kernelNat% (groupedB 0 1 3 0 LatticeNums.R1)
theorem b_0_3_4_eq : b_0_3_4 = groupedB 0 1 3 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_3_4_eq

noncomputable def b_0_3_5 := kernelNat% (groupedB 0 2 3 0 LatticeNums.R1)
theorem b_0_3_5_eq : b_0_3_5 = groupedB 0 2 3 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_3_5_eq

noncomputable def b_0_3_6 := kernelNat% (groupedB 0 3 3 0 LatticeNums.R1)
theorem b_0_3_6_eq : b_0_3_6 = groupedB 0 3 3 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_3_6_eq

noncomputable def b_0_3_7 := kernelNat% (groupedB 0 4 3 0 LatticeNums.R1)
theorem b_0_3_7_eq : b_0_3_7 = groupedB 0 4 3 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_3_7_eq

noncomputable def b_0_3_8 := kernelNat% (groupedB 0 5 3 0 LatticeNums.R1)
theorem b_0_3_8_eq : b_0_3_8 = groupedB 0 5 3 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_3_8_eq

end Wide.Trace.Saved
