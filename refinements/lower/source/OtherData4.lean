import Rises
import RimData4
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_4_1_1 := kernelNat% (shift 4 9 (fun _ x ↦ min 3 (x+1)) r_4_1)
theorem o_4_1_1_eq : o_4_1_1 = raisedTopB 4 1 (rimB 4 0 1 LatticeNums.g4 LatticeNums.u4) := by
  have e : EdenReads.permute (EdenBaseFast.cut 4+1) (5+4)
      (rimB 4 0 1 LatticeNums.g4 LatticeNums.u4) = r_4_1 := r_4_1_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_4_1_1_eq

noncomputable def o_4_1_2 := kernelNat% (shift 4 9 (fun _ x ↦ min 3 (x+1)) r_4_2)
theorem o_4_1_2_eq : o_4_1_2 = raisedTopB 4 1 (rimB 4 0 2 LatticeNums.g4 LatticeNums.u4) := by
  have e : EdenReads.permute (EdenBaseFast.cut 4+1) (5+4)
      (rimB 4 0 2 LatticeNums.g4 LatticeNums.u4) = r_4_2 := r_4_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_4_1_2_eq

noncomputable def o_4_1_3 := kernelNat% (shift 4 9 (fun _ x ↦ min 3 (x+1)) r_4_3)
theorem o_4_1_3_eq : o_4_1_3 = raisedTopB 4 1 (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) := by
  have e : EdenReads.permute (EdenBaseFast.cut 4+1) (5+4)
      (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) = r_4_3 := r_4_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_4_1_3_eq

noncomputable def o_4_2_2 := kernelNat% (shift 4 9 (fun _ x ↦ min 3 (x+2)) r_4_2)
theorem o_4_2_2_eq : o_4_2_2 = raisedTopB 4 2 (rimB 4 0 2 LatticeNums.g4 LatticeNums.u4) := by
  have e : EdenReads.permute (EdenBaseFast.cut 4+1) (5+4)
      (rimB 4 0 2 LatticeNums.g4 LatticeNums.u4) = r_4_2 := r_4_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_4_2_2_eq

noncomputable def o_4_2_3 := kernelNat% (shift 4 9 (fun _ x ↦ min 3 (x+2)) r_4_3)
theorem o_4_2_3_eq : o_4_2_3 = raisedTopB 4 2 (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) := by
  have e : EdenReads.permute (EdenBaseFast.cut 4+1) (5+4)
      (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) = r_4_3 := r_4_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_4_2_3_eq

noncomputable def o_4_3_3 := kernelNat% (shift 4 9 (fun _ x ↦ min 3 (x+3)) r_4_3)
theorem o_4_3_3_eq : o_4_3_3 = raisedTopB 4 3 (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) := by
  have e : EdenReads.permute (EdenBaseFast.cut 4+1) (5+4)
      (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) = r_4_3 := r_4_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_4_3_3_eq

noncomputable def o_4_4_3 := kernelNat% (shift 4 9 (fun _ x ↦ min 3 (x+4)) r_4_3)
theorem o_4_4_3_eq : o_4_4_3 = raisedTopB 4 4 (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) := by
  have e : EdenReads.permute (EdenBaseFast.cut 4+1) (5+4)
      (rimB 4 0 3 LatticeNums.g4 LatticeNums.u4) = r_4_3 := r_4_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_4_4_3_eq

end Wide.Trace.Saved
