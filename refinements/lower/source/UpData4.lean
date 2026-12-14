import WideLiteral
import Rises
import NumG4
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def u_4_1_1 := kernelNat% (upB 4 0 1 LatticeNums.g4)
theorem u_4_1_1_eq : u_4_1_1 = upB 4 0 1 LatticeNums.g4 := by decide +kernel
#print axioms u_4_1_1_eq

noncomputable def u_4_1_2 := kernelNat% (upB 4 1 1 LatticeNums.g4)
theorem u_4_1_2_eq : u_4_1_2 = upB 4 1 1 LatticeNums.g4 := by decide +kernel
#print axioms u_4_1_2_eq

noncomputable def u_4_1_3 := kernelNat% (upB 4 2 1 LatticeNums.g4)
theorem u_4_1_3_eq : u_4_1_3 = upB 4 2 1 LatticeNums.g4 := by decide +kernel
#print axioms u_4_1_3_eq

noncomputable def u_4_2_2 := kernelNat% (upB 4 0 2 LatticeNums.g4)
theorem u_4_2_2_eq : u_4_2_2 = upB 4 0 2 LatticeNums.g4 := by decide +kernel
#print axioms u_4_2_2_eq

noncomputable def u_4_2_3 := kernelNat% (upB 4 1 2 LatticeNums.g4)
theorem u_4_2_3_eq : u_4_2_3 = upB 4 1 2 LatticeNums.g4 := by decide +kernel
#print axioms u_4_2_3_eq

noncomputable def u_4_3_3 := kernelNat% (upB 4 0 3 LatticeNums.g4)
theorem u_4_3_3_eq : u_4_3_3 = upB 4 0 3 LatticeNums.g4 := by decide +kernel
#print axioms u_4_3_3_eq

noncomputable def u_4_4_3 := kernelNat% (upB 4 0 4 LatticeNums.g4)
theorem u_4_4_3_eq : u_4_4_3 = upB 4 0 4 LatticeNums.g4 := by decide +kernel
#print axioms u_4_4_3_eq

end Wide.Trace.Saved
