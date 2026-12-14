import Rises
import RimData5
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_5_1_1 := kernelNat% (shift 4 10 (fun _ x ↦ min 3 (x+1)) r_5_1)
theorem o_5_1_1_eq : o_5_1_1 = raisedTopB 5 1 (rimB 5 0 1 LatticeNums.g5 LatticeNums.u5) := by
  have e : EdenReads.permute (EdenBaseFast.cut 5+1) (5+5)
      (rimB 5 0 1 LatticeNums.g5 LatticeNums.u5) = r_5_1 := r_5_1_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_5_1_1_eq

noncomputable def o_5_1_2 := kernelNat% (shift 4 10 (fun _ x ↦ min 3 (x+1)) r_5_2)
theorem o_5_1_2_eq : o_5_1_2 = raisedTopB 5 1 (rimB 5 0 2 LatticeNums.g5 LatticeNums.u5) := by
  have e : EdenReads.permute (EdenBaseFast.cut 5+1) (5+5)
      (rimB 5 0 2 LatticeNums.g5 LatticeNums.u5) = r_5_2 := r_5_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_5_1_2_eq

noncomputable def o_5_1_3 := kernelNat% (shift 4 10 (fun _ x ↦ min 3 (x+1)) r_5_3)
theorem o_5_1_3_eq : o_5_1_3 = raisedTopB 5 1 (rimB 5 0 3 LatticeNums.g5 LatticeNums.u5) := by
  have e : EdenReads.permute (EdenBaseFast.cut 5+1) (5+5)
      (rimB 5 0 3 LatticeNums.g5 LatticeNums.u5) = r_5_3 := r_5_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_5_1_3_eq

end Wide.Trace.Saved
