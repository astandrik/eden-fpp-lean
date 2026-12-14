import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_0_5_5 := kernelNat% (groupedB 0 0 5 0 LatticeNums.R1)
theorem b_0_5_5_eq : b_0_5_5 = groupedB 0 0 5 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_5_5_eq

noncomputable def b_0_5_6 := kernelNat% (groupedB 0 1 5 0 LatticeNums.R1)
theorem b_0_5_6_eq : b_0_5_6 = groupedB 0 1 5 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_5_6_eq

noncomputable def b_0_5_7 := kernelNat% (groupedB 0 2 5 0 LatticeNums.R1)
theorem b_0_5_7_eq : b_0_5_7 = groupedB 0 2 5 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_5_7_eq

noncomputable def b_0_5_8 := kernelNat% (groupedB 0 3 5 0 LatticeNums.R1)
theorem b_0_5_8_eq : b_0_5_8 = groupedB 0 3 5 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_5_8_eq

end Wide.Trace.Saved
