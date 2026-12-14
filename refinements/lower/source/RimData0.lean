import WideLiteral
import RimE
import NumG0
import NumU0
import ReadQuick
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def i_0_0 := kernelNat% (rimB 0 0 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_0_eq : i_0_0 = rimB 0 0 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_0_eq

noncomputable def i_0_1 := kernelNat% (rimB 0 1 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_1_eq : i_0_1 = rimB 0 1 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_1_eq

noncomputable def i_0_2 := kernelNat% (rimB 0 2 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_2_eq : i_0_2 = rimB 0 2 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_2_eq

noncomputable def i_0_3 := kernelNat% (rimB 0 3 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_3_eq : i_0_3 = rimB 0 3 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_3_eq

noncomputable def i_0_4 := kernelNat% (rimB 0 4 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_4_eq : i_0_4 = rimB 0 4 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_4_eq

noncomputable def i_0_5 := kernelNat% (rimB 0 5 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_5_eq : i_0_5 = rimB 0 5 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_5_eq

noncomputable def i_0_6 := kernelNat% (rimB 0 6 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_6_eq : i_0_6 = rimB 0 6 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_6_eq

noncomputable def i_0_7 := kernelNat% (rimB 0 7 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_7_eq : i_0_7 = rimB 0 7 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_7_eq

noncomputable def i_0_8 := kernelNat% (rimB 0 8 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_8_eq : i_0_8 = rimB 0 8 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_8_eq

noncomputable def i_0_9 := kernelNat% (rimB 0 9 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_9_eq : i_0_9 = rimB 0 9 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_9_eq

noncomputable def i_0_10 := kernelNat% (rimB 0 10 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_10_eq : i_0_10 = rimB 0 10 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_10_eq

noncomputable def i_0_11 := kernelNat% (rimB 0 11 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_11_eq : i_0_11 = rimB 0 11 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_11_eq

noncomputable def i_0_12 := kernelNat% (rimB 0 12 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_12_eq : i_0_12 = rimB 0 12 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_12_eq

noncomputable def i_0_13 := kernelNat% (rimB 0 13 0 LatticeNums.g0 LatticeNums.u0)
theorem i_0_13_eq : i_0_13 = rimB 0 13 0 LatticeNums.g0 LatticeNums.u0 := by decide +kernel
#print axioms i_0_13_eq

noncomputable def r_0_1 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 1 LatticeNums.g0 LatticeNums.u0))
theorem r_0_1_eq : r_0_1 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 1 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_1_eq

noncomputable def r_0_2 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 2 LatticeNums.g0 LatticeNums.u0))
theorem r_0_2_eq : r_0_2 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 2 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_2_eq

noncomputable def r_0_3 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 3 LatticeNums.g0 LatticeNums.u0))
theorem r_0_3_eq : r_0_3 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 3 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_3_eq

noncomputable def r_0_4 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 4 LatticeNums.g0 LatticeNums.u0))
theorem r_0_4_eq : r_0_4 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 4 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_4_eq

noncomputable def r_0_5 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 5 LatticeNums.g0 LatticeNums.u0))
theorem r_0_5_eq : r_0_5 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 5 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_5_eq

noncomputable def r_0_6 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 6 LatticeNums.g0 LatticeNums.u0))
theorem r_0_6_eq : r_0_6 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 6 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_6_eq

noncomputable def r_0_7 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 7 LatticeNums.g0 LatticeNums.u0))
theorem r_0_7_eq : r_0_7 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 7 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_7_eq

noncomputable def r_0_8 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 8 LatticeNums.g0 LatticeNums.u0))
theorem r_0_8_eq : r_0_8 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 8 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_8_eq

noncomputable def r_0_9 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 9 LatticeNums.g0 LatticeNums.u0))
theorem r_0_9_eq : r_0_9 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 9 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_9_eq

noncomputable def r_0_10 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 10 LatticeNums.g0 LatticeNums.u0))
theorem r_0_10_eq : r_0_10 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 10 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_10_eq

noncomputable def r_0_11 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0))
theorem r_0_11_eq : r_0_11 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_11_eq

noncomputable def r_0_12 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0))
theorem r_0_12_eq : r_0_12 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_12_eq

noncomputable def r_0_13 := kernelNat% (EdenReads.fastPerm 14 5 (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0))
theorem r_0_13_eq : r_0_13 = EdenReads.permute (EdenBaseFast.cut 0+1) (5+0) (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) := by
  rw [← EdenReads.quick_eq (k:=0) (by decide)]
  decide +kernel
#print axioms r_0_13_eq

noncomputable def active_0 := kernelNat% (middle 0)
theorem active_0_eq : active_0 = middle 0 := by decide +kernel
#print axioms active_0_eq

end Wide.Trace.Saved
