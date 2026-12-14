import Rises
import RimData0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_0_5_5 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_5)
theorem o_0_5_5_eq : o_0_5_5 = raisedTopB 0 5 (rimB 0 0 5 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 5 LatticeNums.g0 LatticeNums.u0) = r_0_5 := r_0_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_5_eq

noncomputable def o_0_5_6 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_6)
theorem o_0_5_6_eq : o_0_5_6 = raisedTopB 0 5 (rimB 0 0 6 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 6 LatticeNums.g0 LatticeNums.u0) = r_0_6 := r_0_6_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_6_eq

noncomputable def o_0_5_7 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_7)
theorem o_0_5_7_eq : o_0_5_7 = raisedTopB 0 5 (rimB 0 0 7 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 7 LatticeNums.g0 LatticeNums.u0) = r_0_7 := r_0_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_7_eq

noncomputable def o_0_5_8 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_8)
theorem o_0_5_8_eq : o_0_5_8 = raisedTopB 0 5 (rimB 0 0 8 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 8 LatticeNums.g0 LatticeNums.u0) = r_0_8 := r_0_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_8_eq

noncomputable def o_0_5_9 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_9)
theorem o_0_5_9_eq : o_0_5_9 = raisedTopB 0 5 (rimB 0 0 9 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 9 LatticeNums.g0 LatticeNums.u0) = r_0_9 := r_0_9_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_9_eq

noncomputable def o_0_5_10 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_10)
theorem o_0_5_10_eq : o_0_5_10 = raisedTopB 0 5 (rimB 0 0 10 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 10 LatticeNums.g0 LatticeNums.u0) = r_0_10 := r_0_10_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_10_eq

noncomputable def o_0_5_11 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_11)
theorem o_0_5_11_eq : o_0_5_11 = raisedTopB 0 5 (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0) = r_0_11 := r_0_11_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_11_eq

noncomputable def o_0_5_12 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_12)
theorem o_0_5_12_eq : o_0_5_12 = raisedTopB 0 5 (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) = r_0_12 := r_0_12_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_12_eq

noncomputable def o_0_5_13 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+5)) r_0_13)
theorem o_0_5_13_eq : o_0_5_13 = raisedTopB 0 5 (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) = r_0_13 := r_0_13_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_5_13_eq

end Wide.Trace.Saved
