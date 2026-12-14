import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_0_2_2 := kernelNat% (groupedB 0 0 2 0 LatticeNums.R1)
theorem b_0_2_2_eq : b_0_2_2 = groupedB 0 0 2 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_2_2_eq

noncomputable def b_0_2_3 := kernelNat% (groupedB 0 1 2 0 LatticeNums.R1)
theorem b_0_2_3_eq : b_0_2_3 = groupedB 0 1 2 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_2_3_eq

noncomputable def b_0_2_4 := kernelNat% (groupedB 0 2 2 0 LatticeNums.R1)
theorem b_0_2_4_eq : b_0_2_4 = groupedB 0 2 2 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_2_4_eq

noncomputable def b_0_2_5 := kernelNat% (groupedB 0 3 2 0 LatticeNums.R1)
theorem b_0_2_5_eq : b_0_2_5 = groupedB 0 3 2 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_2_5_eq

noncomputable def b_0_2_6 := kernelNat% (groupedB 0 4 2 0 LatticeNums.R1)
theorem b_0_2_6_eq : b_0_2_6 = groupedB 0 4 2 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_2_6_eq

noncomputable def b_0_2_7 := kernelNat% (groupedB 0 5 2 0 LatticeNums.R1)
theorem b_0_2_7_eq : b_0_2_7 = groupedB 0 5 2 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_2_7_eq

noncomputable def b_0_2_8 := kernelNat% (groupedB 0 6 2 0 LatticeNums.R1)
theorem b_0_2_8_eq : b_0_2_8 = groupedB 0 6 2 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_2_8_eq

end Wide.Trace.Saved
