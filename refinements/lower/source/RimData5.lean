import WideLiteral
import RimE
import NumG5
import NumU5
import ReadQuick
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def i_5_0 := kernelNat% (rimB 5 0 0 LatticeNums.g5 LatticeNums.u5)
theorem i_5_0_eq : i_5_0 = rimB 5 0 0 LatticeNums.g5 LatticeNums.u5 := by decide +kernel
#print axioms i_5_0_eq

noncomputable def i_5_1 := kernelNat% (rimB 5 1 0 LatticeNums.g5 LatticeNums.u5)
theorem i_5_1_eq : i_5_1 = rimB 5 1 0 LatticeNums.g5 LatticeNums.u5 := by decide +kernel
#print axioms i_5_1_eq

noncomputable def i_5_2 := kernelNat% (rimB 5 2 0 LatticeNums.g5 LatticeNums.u5)
theorem i_5_2_eq : i_5_2 = rimB 5 2 0 LatticeNums.g5 LatticeNums.u5 := by decide +kernel
#print axioms i_5_2_eq

noncomputable def i_5_3 := kernelNat% (rimB 5 3 0 LatticeNums.g5 LatticeNums.u5)
theorem i_5_3_eq : i_5_3 = rimB 5 3 0 LatticeNums.g5 LatticeNums.u5 := by decide +kernel
#print axioms i_5_3_eq

noncomputable def r_5_1 := kernelNat% (EdenReads.fastPerm 4 10 (rimB 5 0 1 LatticeNums.g5 LatticeNums.u5))
theorem r_5_1_eq : r_5_1 = EdenReads.permute (EdenBaseFast.cut 5+1) (5+5) (rimB 5 0 1 LatticeNums.g5 LatticeNums.u5) := by
  rw [← EdenReads.quick_eq (k:=5) (by decide)]
  decide +kernel
#print axioms r_5_1_eq

noncomputable def r_5_2 := kernelNat% (EdenReads.fastPerm 4 10 (rimB 5 0 2 LatticeNums.g5 LatticeNums.u5))
theorem r_5_2_eq : r_5_2 = EdenReads.permute (EdenBaseFast.cut 5+1) (5+5) (rimB 5 0 2 LatticeNums.g5 LatticeNums.u5) := by
  rw [← EdenReads.quick_eq (k:=5) (by decide)]
  decide +kernel
#print axioms r_5_2_eq

noncomputable def r_5_3 := kernelNat% (EdenReads.fastPerm 4 10 (rimB 5 0 3 LatticeNums.g5 LatticeNums.u5))
theorem r_5_3_eq : r_5_3 = EdenReads.permute (EdenBaseFast.cut 5+1) (5+5) (rimB 5 0 3 LatticeNums.g5 LatticeNums.u5) := by
  rw [← EdenReads.quick_eq (k:=5) (by decide)]
  decide +kernel
#print axioms r_5_3_eq

noncomputable def active_5 := kernelNat% (middle 5)
theorem active_5_eq : active_5 = middle 5 := by decide +kernel
#print axioms active_5_eq

end Wide.Trace.Saved
