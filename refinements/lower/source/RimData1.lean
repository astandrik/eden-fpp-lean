import WideLiteral
import RimE
import NumG1
import NumU1
import ReadQuick
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def i_1_0 := kernelNat% (rimB 1 0 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_0_eq : i_1_0 = rimB 1 0 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_0_eq

noncomputable def i_1_1 := kernelNat% (rimB 1 1 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_1_eq : i_1_1 = rimB 1 1 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_1_eq

noncomputable def i_1_2 := kernelNat% (rimB 1 2 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_2_eq : i_1_2 = rimB 1 2 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_2_eq

noncomputable def i_1_3 := kernelNat% (rimB 1 3 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_3_eq : i_1_3 = rimB 1 3 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_3_eq

noncomputable def i_1_4 := kernelNat% (rimB 1 4 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_4_eq : i_1_4 = rimB 1 4 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_4_eq

noncomputable def i_1_5 := kernelNat% (rimB 1 5 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_5_eq : i_1_5 = rimB 1 5 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_5_eq

noncomputable def i_1_6 := kernelNat% (rimB 1 6 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_6_eq : i_1_6 = rimB 1 6 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_6_eq

noncomputable def i_1_7 := kernelNat% (rimB 1 7 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_7_eq : i_1_7 = rimB 1 7 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_7_eq

noncomputable def i_1_8 := kernelNat% (rimB 1 8 0 LatticeNums.g1 LatticeNums.u1)
theorem i_1_8_eq : i_1_8 = rimB 1 8 0 LatticeNums.g1 LatticeNums.u1 := by decide +kernel
#print axioms i_1_8_eq

noncomputable def r_1_1 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 1 LatticeNums.g1 LatticeNums.u1))
theorem r_1_1_eq : r_1_1 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 1 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_1_eq

noncomputable def r_1_2 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 2 LatticeNums.g1 LatticeNums.u1))
theorem r_1_2_eq : r_1_2 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 2 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_2_eq

noncomputable def r_1_3 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1))
theorem r_1_3_eq : r_1_3 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_3_eq

noncomputable def r_1_4 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1))
theorem r_1_4_eq : r_1_4 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_4_eq

noncomputable def r_1_5 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1))
theorem r_1_5_eq : r_1_5 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_5_eq

noncomputable def r_1_6 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1))
theorem r_1_6_eq : r_1_6 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_6_eq

noncomputable def r_1_7 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1))
theorem r_1_7_eq : r_1_7 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_7_eq

noncomputable def r_1_8 := kernelNat% (EdenReads.fastPerm 9 6 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1))
theorem r_1_8_eq : r_1_8 = EdenReads.permute (EdenBaseFast.cut 1+1) (5+1) (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  rw [← EdenReads.quick_eq (k:=1) (by decide)]
  decide +kernel
#print axioms r_1_8_eq

noncomputable def active_1 := kernelNat% (middle 1)
theorem active_1_eq : active_1 = middle 1 := by decide +kernel
#print axioms active_1_eq

end Wide.Trace.Saved
