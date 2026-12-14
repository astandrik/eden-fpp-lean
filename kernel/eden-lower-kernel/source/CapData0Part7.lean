import WideLiteral
import ClipBand
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def b_0_7_7 := kernelNat% (groupedB 0 0 7 0 LatticeNums.R1)
theorem b_0_7_7_eq : b_0_7_7 = groupedB 0 0 7 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_7_7_eq

noncomputable def b_0_7_8 := kernelNat% (groupedB 0 1 7 0 LatticeNums.R1)
theorem b_0_7_8_eq : b_0_7_8 = groupedB 0 1 7 0 LatticeNums.R1 := by decide +kernel
#print axioms b_0_7_8_eq

end Wide.Trace.Saved
