import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_0_4_4 := kernelNat% (groupedB 0 0 4 0 LatticeNums.R1)
theorem b_0_4_4_eq : b_0_4_4 = groupedB 0 0 4 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_4_4_eq

noncomputable def b_0_4_5 := kernelNat% (groupedB 0 1 4 0 LatticeNums.R1)
theorem b_0_4_5_eq : b_0_4_5 = groupedB 0 1 4 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_4_5_eq

noncomputable def b_0_4_6 := kernelNat% (groupedB 0 2 4 0 LatticeNums.R1)
theorem b_0_4_6_eq : b_0_4_6 = groupedB 0 2 4 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_4_6_eq

noncomputable def b_0_4_7 := kernelNat% (groupedB 0 3 4 0 LatticeNums.R1)
theorem b_0_4_7_eq : b_0_4_7 = groupedB 0 3 4 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_4_7_eq

noncomputable def b_0_4_8 := kernelNat% (groupedB 0 4 4 0 LatticeNums.R1)
theorem b_0_4_8_eq : b_0_4_8 = groupedB 0 4 4 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_4_8_eq

end Wide.Trace.Saved
