import Rises
import RimData0
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_0_11_11 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+11)) r_0_11)
theorem o_0_11_11_eq : o_0_11_11 = raisedTopB 0 11 (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 11 LatticeNums.g0 LatticeNums.u0) = r_0_11 := r_0_11_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_11_11_eq

noncomputable def o_0_11_12 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+11)) r_0_12)
theorem o_0_11_12_eq : o_0_11_12 = raisedTopB 0 11 (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) = r_0_12 := r_0_12_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_11_12_eq

noncomputable def o_0_11_13 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+11)) r_0_13)
theorem o_0_11_13_eq : o_0_11_13 = raisedTopB 0 11 (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) = r_0_13 := r_0_13_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_11_13_eq

noncomputable def o_0_12_12 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+12)) r_0_12)
theorem o_0_12_12_eq : o_0_12_12 = raisedTopB 0 12 (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 12 LatticeNums.g0 LatticeNums.u0) = r_0_12 := r_0_12_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_12_12_eq

noncomputable def o_0_12_13 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+12)) r_0_13)
theorem o_0_12_13_eq : o_0_12_13 = raisedTopB 0 12 (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) = r_0_13 := r_0_13_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_12_13_eq

noncomputable def o_0_13_13 := kernelNat% (shift 14 5 (fun _ x ↦ min 13 (x+13)) r_0_13)
theorem o_0_13_13_eq : o_0_13_13 = raisedTopB 0 13 (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) := by
  have e : EdenReads.permute (EdenBaseFast.cut 0+1) (5+0)
      (rimB 0 0 13 LatticeNums.g0 LatticeNums.u0) = r_0_13 := r_0_13_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_0_13_13_eq

end Wide.Trace.Saved
