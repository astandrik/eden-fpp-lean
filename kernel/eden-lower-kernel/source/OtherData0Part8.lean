import Rises
import RimData0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_0_8_8 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+8)) r_0_8)
theorem o_0_8_8_eq : o_0_8_8 = raisedTopB 0 8 (rimB 0 0 8 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 8 LatticeNums.g0 LatticeNums.u0) = r_0_8 := r_0_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_8_8_eq

noncomputable def o_0_8_9 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+8)) r_0_9)
theorem o_0_8_9_eq : o_0_8_9 = raisedTopB 0 8 (rimB 0 0 9 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 9 LatticeNums.g0 LatticeNums.u0) = r_0_9 := r_0_9_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_8_9_eq

noncomputable def o_0_8_10 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+8)) r_0_10)
theorem o_0_8_10_eq : o_0_8_10 = raisedTopB 0 8 (rimB 0 0 10 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 10 LatticeNums.g0 LatticeNums.u0) = r_0_10 := r_0_10_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_8_10_eq

noncomputable def o_0_8_11 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+8)) r_0_11)
theorem o_0_8_11_eq : o_0_8_11 = raisedTopB 0 8 (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0) = r_0_11 := r_0_11_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_8_11_eq

noncomputable def o_0_8_12 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+8)) r_0_12)
theorem o_0_8_12_eq : o_0_8_12 = raisedTopB 0 8 (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) = r_0_12 := r_0_12_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_8_12_eq

noncomputable def o_0_8_13 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+8)) r_0_13)
theorem o_0_8_13_eq : o_0_8_13 = raisedTopB 0 8 (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) = r_0_13 := r_0_13_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_8_13_eq

end Wide.Trace.Saved
