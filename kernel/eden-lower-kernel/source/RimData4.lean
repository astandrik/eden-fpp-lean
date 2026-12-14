import WideLiteral
import RimE
import NumG4
import NumU4
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def i_4_0 := kernelNat% (rimB 4 0 0 LatticeNums.g4 LatticeNums.u4)
theorem i_4_0_eq : i_4_0 = rimB 4 0 0 LatticeNums.g4 LatticeNums.u4 := by decide +kernel
#print axioms i_4_0_eq

noncomputable def i_4_1 := kernelNat% (rimB 4 1 0 LatticeNums.g4 LatticeNums.u4)
theorem i_4_1_eq : i_4_1 = rimB 4 1 0 LatticeNums.g4 LatticeNums.u4 := by decide +kernel
#print axioms i_4_1_eq

noncomputable def i_4_2 := kernelNat% (rimB 4 2 0 LatticeNums.g4 LatticeNums.u4)
theorem i_4_2_eq : i_4_2 = rimB 4 2 0 LatticeNums.g4 LatticeNums.u4 := by decide +kernel
#print axioms i_4_2_eq

noncomputable def i_4_3 := kernelNat% (rimB 4 3 0 LatticeNums.g4 LatticeNums.u4)
theorem i_4_3_eq : i_4_3 = rimB 4 3 0 LatticeNums.g4 LatticeNums.u4 := by decide +kernel
#print axioms i_4_3_eq

noncomputable def r_4_1 := kernelNat% (EdenReads.permute 4 9 (rimB 4 0 1 LatticeNums.g4 LatticeNums.u4))
theorem r_4_1_eq : r_4_1 = EdenReads.permute 4 9 (rimB 4 0 1 LatticeNums.g4 LatticeNums.u4) := by decide +kernel
#print axioms r_4_1_eq

noncomputable def r_4_2 := kernelNat% (EdenReads.permute 4 9 (rimB 4 0 2 LatticeNums.g4 LatticeNums.u4))
theorem r_4_2_eq : r_4_2 = EdenReads.permute 4 9 (rimB 4 0 2 LatticeNums.g4 LatticeNums.u4) := by decide +kernel
#print axioms r_4_2_eq

noncomputable def r_4_3 := kernelNat% (EdenReads.permute 4 9 (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4))
theorem r_4_3_eq : r_4_3 = EdenReads.permute 4 9 (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) := by decide +kernel
#print axioms r_4_3_eq

noncomputable def active_4 := kernelNat% (middle 4)
theorem active_4_eq : active_4 = middle 4 := by decide +kernel
#print axioms active_4_eq

end Wide.Trace.Saved
