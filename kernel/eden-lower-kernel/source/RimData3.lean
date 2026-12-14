import WideLiteral
import RimE
import NumG3
import NumU3
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def i_3_0 := kernelNat% (rimB 3 0 0 LatticeNums.g3 LatticeNums.u3)
theorem i_3_0_eq : i_3_0 = rimB 3 0 0 LatticeNums.g3 LatticeNums.u3 := by decide +kernel
#print axioms i_3_0_eq

noncomputable def i_3_1 := kernelNat% (rimB 3 1 0 LatticeNums.g3 LatticeNums.u3)
theorem i_3_1_eq : i_3_1 = rimB 3 1 0 LatticeNums.g3 LatticeNums.u3 := by decide +kernel
#print axioms i_3_1_eq

noncomputable def i_3_2 := kernelNat% (rimB 3 2 0 LatticeNums.g3 LatticeNums.u3)
theorem i_3_2_eq : i_3_2 = rimB 3 2 0 LatticeNums.g3 LatticeNums.u3 := by decide +kernel
#print axioms i_3_2_eq

noncomputable def i_3_3 := kernelNat% (rimB 3 3 0 LatticeNums.g3 LatticeNums.u3)
theorem i_3_3_eq : i_3_3 = rimB 3 3 0 LatticeNums.g3 LatticeNums.u3 := by decide +kernel
#print axioms i_3_3_eq

noncomputable def i_3_4 := kernelNat% (rimB 3 4 0 LatticeNums.g3 LatticeNums.u3)
theorem i_3_4_eq : i_3_4 = rimB 3 4 0 LatticeNums.g3 LatticeNums.u3 := by decide +kernel
#print axioms i_3_4_eq

noncomputable def r_3_1 := kernelNat% (EdenReads.permute 5 8 (rimB 3 0 1 LatticeNums.g3 LatticeNums.u3))
theorem r_3_1_eq : r_3_1 = EdenReads.permute 5 8 (rimB 3 0 1 LatticeNums.g3 LatticeNums.u3) := by decide +kernel
#print axioms r_3_1_eq

noncomputable def r_3_2 := kernelNat% (EdenReads.permute 5 8 (rimB 3 0 2 LatticeNums.g3 LatticeNums.u3))
theorem r_3_2_eq : r_3_2 = EdenReads.permute 5 8 (rimB 3 0 2 LatticeNums.g3 LatticeNums.u3) := by decide +kernel
#print axioms r_3_2_eq

noncomputable def r_3_3 := kernelNat% (EdenReads.permute 5 8 (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3))
theorem r_3_3_eq : r_3_3 = EdenReads.permute 5 8 (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3) := by decide +kernel
#print axioms r_3_3_eq

noncomputable def r_3_4 := kernelNat% (EdenReads.permute 5 8 (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3))
theorem r_3_4_eq : r_3_4 = EdenReads.permute 5 8 (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) := by decide +kernel
#print axioms r_3_4_eq

noncomputable def active_3 := kernelNat% (middle 3)
theorem active_3_eq : active_3 = middle 3 := by decide +kernel
#print axioms active_3_eq

end Wide.Trace.Saved
