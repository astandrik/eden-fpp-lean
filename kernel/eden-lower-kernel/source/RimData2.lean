import WideLiteral
import RimE
import NumG2
import NumU2
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def i_2_0 := kernelNat% (rimB 2 0 0 LatticeNums.g2 LatticeNums.u2)
theorem i_2_0_eq : i_2_0 = rimB 2 0 0 LatticeNums.g2 LatticeNums.u2 := by decide +kernel
#print axioms i_2_0_eq

noncomputable def i_2_1 := kernelNat% (rimB 2 1 0 LatticeNums.g2 LatticeNums.u2)
theorem i_2_1_eq : i_2_1 = rimB 2 1 0 LatticeNums.g2 LatticeNums.u2 := by decide +kernel
#print axioms i_2_1_eq

noncomputable def i_2_2 := kernelNat% (rimB 2 2 0 LatticeNums.g2 LatticeNums.u2)
theorem i_2_2_eq : i_2_2 = rimB 2 2 0 LatticeNums.g2 LatticeNums.u2 := by decide +kernel
#print axioms i_2_2_eq

noncomputable def i_2_3 := kernelNat% (rimB 2 3 0 LatticeNums.g2 LatticeNums.u2)
theorem i_2_3_eq : i_2_3 = rimB 2 3 0 LatticeNums.g2 LatticeNums.u2 := by decide +kernel
#print axioms i_2_3_eq

noncomputable def i_2_4 := kernelNat% (rimB 2 4 0 LatticeNums.g2 LatticeNums.u2)
theorem i_2_4_eq : i_2_4 = rimB 2 4 0 LatticeNums.g2 LatticeNums.u2 := by decide +kernel
#print axioms i_2_4_eq

noncomputable def i_2_5 := kernelNat% (rimB 2 5 0 LatticeNums.g2 LatticeNums.u2)
theorem i_2_5_eq : i_2_5 = rimB 2 5 0 LatticeNums.g2 LatticeNums.u2 := by decide +kernel
#print axioms i_2_5_eq

noncomputable def r_2_1 := kernelNat% (EdenReads.permute 6 7 (rimB 2 0 1 LatticeNums.g2 LatticeNums.u2))
theorem r_2_1_eq : r_2_1 = EdenReads.permute 6 7 (rimB 2 0 1 LatticeNums.g2 LatticeNums.u2) := by decide +kernel
#print axioms r_2_1_eq

noncomputable def r_2_2 := kernelNat% (EdenReads.permute 6 7 (rimB 2 0 2 LatticeNums.g2 LatticeNums.u2))
theorem r_2_2_eq : r_2_2 = EdenReads.permute 6 7 (rimB 2 0 2 LatticeNums.g2 LatticeNums.u2) := by decide +kernel
#print axioms r_2_2_eq

noncomputable def r_2_3 := kernelNat% (EdenReads.permute 6 7 (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2))
theorem r_2_3_eq : r_2_3 = EdenReads.permute 6 7 (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2) := by decide +kernel
#print axioms r_2_3_eq

noncomputable def r_2_4 := kernelNat% (EdenReads.permute 6 7 (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2))
theorem r_2_4_eq : r_2_4 = EdenReads.permute 6 7 (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) := by decide +kernel
#print axioms r_2_4_eq

noncomputable def r_2_5 := kernelNat% (EdenReads.permute 6 7 (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2))
theorem r_2_5_eq : r_2_5 = EdenReads.permute 6 7 (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) := by decide +kernel
#print axioms r_2_5_eq

noncomputable def active_2 := kernelNat% (middle 2)
theorem active_2_eq : active_2 = middle 2 := by decide +kernel
#print axioms active_2_eq

end Wide.Trace.Saved
