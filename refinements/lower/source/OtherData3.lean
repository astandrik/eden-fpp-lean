import Rises
import RimData3
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_3_1_1 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+1)) r_3_1)
theorem o_3_1_1_eq : o_3_1_1 = raisedTopB 3 1 (rimB 3 0 1 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 1 LatticeNums.g3 LatticeNums.u3) = r_3_1 := r_3_1_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_1_1_eq

noncomputable def o_3_1_2 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+1)) r_3_2)
theorem o_3_1_2_eq : o_3_1_2 = raisedTopB 3 1 (rimB 3 0 2 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 2 LatticeNums.g3 LatticeNums.u3) = r_3_2 := r_3_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_1_2_eq

noncomputable def o_3_1_3 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+1)) r_3_3)
theorem o_3_1_3_eq : o_3_1_3 = raisedTopB 3 1 (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3) = r_3_3 := r_3_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_1_3_eq

noncomputable def o_3_1_4 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+1)) r_3_4)
theorem o_3_1_4_eq : o_3_1_4 = raisedTopB 3 1 (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) = r_3_4 := r_3_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_1_4_eq

noncomputable def o_3_2_2 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+2)) r_3_2)
theorem o_3_2_2_eq : o_3_2_2 = raisedTopB 3 2 (rimB 3 0 2 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 2 LatticeNums.g3 LatticeNums.u3) = r_3_2 := r_3_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_2_2_eq

noncomputable def o_3_2_3 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+2)) r_3_3)
theorem o_3_2_3_eq : o_3_2_3 = raisedTopB 3 2 (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3) = r_3_3 := r_3_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_2_3_eq

noncomputable def o_3_2_4 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+2)) r_3_4)
theorem o_3_2_4_eq : o_3_2_4 = raisedTopB 3 2 (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) = r_3_4 := r_3_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_2_4_eq

noncomputable def o_3_3_3 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+3)) r_3_3)
theorem o_3_3_3_eq : o_3_3_3 = raisedTopB 3 3 (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 3 LatticeNums.g3 LatticeNums.u3) = r_3_3 := r_3_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_3_3_eq

noncomputable def o_3_3_4 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+3)) r_3_4)
theorem o_3_3_4_eq : o_3_3_4 = raisedTopB 3 3 (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) = r_3_4 := r_3_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_3_4_eq

noncomputable def o_3_4_4 := kernelNat% (shift 5 8 (fun _ x ↦ min 4 (x+4)) r_3_4)
theorem o_3_4_4_eq : o_3_4_4 = raisedTopB 3 4 (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) := by
  have e : EdenReads.permute (EdenBaseFast.cut 3+1) (5+3)
      (rimB 3 0 4 LatticeNums.g3 LatticeNums.u3) = r_3_4 := r_3_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_3_4_4_eq

end Wide.Trace.Saved
