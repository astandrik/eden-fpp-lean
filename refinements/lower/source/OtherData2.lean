import Rises
import RimData2
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_2_1_1 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+1)) r_2_1)
theorem o_2_1_1_eq : o_2_1_1 = raisedTopB 2 1 (rimB 2 0 1 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 1 LatticeNums.g2 LatticeNums.u2) = r_2_1 := r_2_1_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_1_1_eq

noncomputable def o_2_1_2 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+1)) r_2_2)
theorem o_2_1_2_eq : o_2_1_2 = raisedTopB 2 1 (rimB 2 0 2 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 2 LatticeNums.g2 LatticeNums.u2) = r_2_2 := r_2_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_1_2_eq

noncomputable def o_2_1_3 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+1)) r_2_3)
theorem o_2_1_3_eq : o_2_1_3 = raisedTopB 2 1 (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2) = r_2_3 := r_2_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_1_3_eq

noncomputable def o_2_1_4 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+1)) r_2_4)
theorem o_2_1_4_eq : o_2_1_4 = raisedTopB 2 1 (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) = r_2_4 := r_2_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_1_4_eq

noncomputable def o_2_1_5 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+1)) r_2_5)
theorem o_2_1_5_eq : o_2_1_5 = raisedTopB 2 1 (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) = r_2_5 := r_2_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_1_5_eq

noncomputable def o_2_2_2 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+2)) r_2_2)
theorem o_2_2_2_eq : o_2_2_2 = raisedTopB 2 2 (rimB 2 0 2 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 2 LatticeNums.g2 LatticeNums.u2) = r_2_2 := r_2_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_2_2_eq

noncomputable def o_2_2_3 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+2)) r_2_3)
theorem o_2_2_3_eq : o_2_2_3 = raisedTopB 2 2 (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2) = r_2_3 := r_2_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_2_3_eq

noncomputable def o_2_2_4 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+2)) r_2_4)
theorem o_2_2_4_eq : o_2_2_4 = raisedTopB 2 2 (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) = r_2_4 := r_2_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_2_4_eq

noncomputable def o_2_2_5 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+2)) r_2_5)
theorem o_2_2_5_eq : o_2_2_5 = raisedTopB 2 2 (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) = r_2_5 := r_2_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_2_5_eq

noncomputable def o_2_3_3 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+3)) r_2_3)
theorem o_2_3_3_eq : o_2_3_3 = raisedTopB 2 3 (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 3 LatticeNums.g2 LatticeNums.u2) = r_2_3 := r_2_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_3_3_eq

noncomputable def o_2_3_4 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+3)) r_2_4)
theorem o_2_3_4_eq : o_2_3_4 = raisedTopB 2 3 (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) = r_2_4 := r_2_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_3_4_eq

noncomputable def o_2_3_5 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+3)) r_2_5)
theorem o_2_3_5_eq : o_2_3_5 = raisedTopB 2 3 (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) = r_2_5 := r_2_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_3_5_eq

noncomputable def o_2_4_4 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+4)) r_2_4)
theorem o_2_4_4_eq : o_2_4_4 = raisedTopB 2 4 (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 4 LatticeNums.g2 LatticeNums.u2) = r_2_4 := r_2_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_4_4_eq

noncomputable def o_2_4_5 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+4)) r_2_5)
theorem o_2_4_5_eq : o_2_4_5 = raisedTopB 2 4 (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) = r_2_5 := r_2_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_4_5_eq

noncomputable def o_2_5_5 := kernelNat% (shift 6 7 (fun _ x ↦ min 5 (x+5)) r_2_5)
theorem o_2_5_5_eq : o_2_5_5 = raisedTopB 2 5 (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) := by
  have e : EdenReads.permute (EdenBaseFast.cut 2+1) (5+2)
      (rimB 2 0 5 LatticeNums.g2 LatticeNums.u2) = r_2_5 := r_2_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_2_5_5_eq

end Wide.Trace.Saved
