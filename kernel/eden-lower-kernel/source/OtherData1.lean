import Rises
import RimData1
namespace Wide.Trace.Saved
open EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

noncomputable def o_1_1_1 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_1)
theorem o_1_1_1_eq : o_1_1_1 = raisedTopB 1 1 (rimB 1 0 1 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 1 LatticeNums.g1 LatticeNums.u1) = r_1_1 := r_1_1_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_1_eq

noncomputable def o_1_1_2 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_2)
theorem o_1_1_2_eq : o_1_1_2 = raisedTopB 1 1 (rimB 1 0 2 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 2 LatticeNums.g1 LatticeNums.u1) = r_1_2 := r_1_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_2_eq

noncomputable def o_1_1_3 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_3)
theorem o_1_1_3_eq : o_1_1_3 = raisedTopB 1 1 (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1) = r_1_3 := r_1_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_3_eq

noncomputable def o_1_1_4 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_4)
theorem o_1_1_4_eq : o_1_1_4 = raisedTopB 1 1 (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) = r_1_4 := r_1_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_4_eq

noncomputable def o_1_1_5 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_5)
theorem o_1_1_5_eq : o_1_1_5 = raisedTopB 1 1 (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) = r_1_5 := r_1_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_5_eq

noncomputable def o_1_1_6 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_6)
theorem o_1_1_6_eq : o_1_1_6 = raisedTopB 1 1 (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) = r_1_6 := r_1_6_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_6_eq

noncomputable def o_1_1_7 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_7)
theorem o_1_1_7_eq : o_1_1_7 = raisedTopB 1 1 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) = r_1_7 := r_1_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_7_eq

noncomputable def o_1_1_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+1)) r_1_8)
theorem o_1_1_8_eq : o_1_1_8 = raisedTopB 1 1 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_1_8_eq

noncomputable def o_1_2_2 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+2)) r_1_2)
theorem o_1_2_2_eq : o_1_2_2 = raisedTopB 1 2 (rimB 1 0 2 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 2 LatticeNums.g1 LatticeNums.u1) = r_1_2 := r_1_2_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_2_2_eq

noncomputable def o_1_2_3 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+2)) r_1_3)
theorem o_1_2_3_eq : o_1_2_3 = raisedTopB 1 2 (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1) = r_1_3 := r_1_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_2_3_eq

noncomputable def o_1_2_4 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+2)) r_1_4)
theorem o_1_2_4_eq : o_1_2_4 = raisedTopB 1 2 (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) = r_1_4 := r_1_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_2_4_eq

noncomputable def o_1_2_5 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+2)) r_1_5)
theorem o_1_2_5_eq : o_1_2_5 = raisedTopB 1 2 (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) = r_1_5 := r_1_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_2_5_eq

noncomputable def o_1_2_6 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+2)) r_1_6)
theorem o_1_2_6_eq : o_1_2_6 = raisedTopB 1 2 (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) = r_1_6 := r_1_6_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_2_6_eq

noncomputable def o_1_2_7 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+2)) r_1_7)
theorem o_1_2_7_eq : o_1_2_7 = raisedTopB 1 2 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) = r_1_7 := r_1_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_2_7_eq

noncomputable def o_1_2_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+2)) r_1_8)
theorem o_1_2_8_eq : o_1_2_8 = raisedTopB 1 2 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_2_8_eq

noncomputable def o_1_3_3 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+3)) r_1_3)
theorem o_1_3_3_eq : o_1_3_3 = raisedTopB 1 3 (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 3 LatticeNums.g1 LatticeNums.u1) = r_1_3 := r_1_3_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_3_3_eq

noncomputable def o_1_3_4 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+3)) r_1_4)
theorem o_1_3_4_eq : o_1_3_4 = raisedTopB 1 3 (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) = r_1_4 := r_1_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_3_4_eq

noncomputable def o_1_3_5 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+3)) r_1_5)
theorem o_1_3_5_eq : o_1_3_5 = raisedTopB 1 3 (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) = r_1_5 := r_1_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_3_5_eq

noncomputable def o_1_3_6 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+3)) r_1_6)
theorem o_1_3_6_eq : o_1_3_6 = raisedTopB 1 3 (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) = r_1_6 := r_1_6_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_3_6_eq

noncomputable def o_1_3_7 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+3)) r_1_7)
theorem o_1_3_7_eq : o_1_3_7 = raisedTopB 1 3 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) = r_1_7 := r_1_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_3_7_eq

noncomputable def o_1_3_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+3)) r_1_8)
theorem o_1_3_8_eq : o_1_3_8 = raisedTopB 1 3 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_3_8_eq

noncomputable def o_1_4_4 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+4)) r_1_4)
theorem o_1_4_4_eq : o_1_4_4 = raisedTopB 1 4 (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 4 LatticeNums.g1 LatticeNums.u1) = r_1_4 := r_1_4_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_4_4_eq

noncomputable def o_1_4_5 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+4)) r_1_5)
theorem o_1_4_5_eq : o_1_4_5 = raisedTopB 1 4 (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) = r_1_5 := r_1_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_4_5_eq

noncomputable def o_1_4_6 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+4)) r_1_6)
theorem o_1_4_6_eq : o_1_4_6 = raisedTopB 1 4 (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) = r_1_6 := r_1_6_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_4_6_eq

noncomputable def o_1_4_7 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+4)) r_1_7)
theorem o_1_4_7_eq : o_1_4_7 = raisedTopB 1 4 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) = r_1_7 := r_1_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_4_7_eq

noncomputable def o_1_4_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+4)) r_1_8)
theorem o_1_4_8_eq : o_1_4_8 = raisedTopB 1 4 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_4_8_eq

noncomputable def o_1_5_5 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+5)) r_1_5)
theorem o_1_5_5_eq : o_1_5_5 = raisedTopB 1 5 (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 5 LatticeNums.g1 LatticeNums.u1) = r_1_5 := r_1_5_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_5_5_eq

noncomputable def o_1_5_6 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+5)) r_1_6)
theorem o_1_5_6_eq : o_1_5_6 = raisedTopB 1 5 (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) = r_1_6 := r_1_6_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_5_6_eq

noncomputable def o_1_5_7 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+5)) r_1_7)
theorem o_1_5_7_eq : o_1_5_7 = raisedTopB 1 5 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) = r_1_7 := r_1_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_5_7_eq

noncomputable def o_1_5_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+5)) r_1_8)
theorem o_1_5_8_eq : o_1_5_8 = raisedTopB 1 5 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_5_8_eq

noncomputable def o_1_6_6 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+6)) r_1_6)
theorem o_1_6_6_eq : o_1_6_6 = raisedTopB 1 6 (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 6 LatticeNums.g1 LatticeNums.u1) = r_1_6 := r_1_6_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_6_6_eq

noncomputable def o_1_6_7 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+6)) r_1_7)
theorem o_1_6_7_eq : o_1_6_7 = raisedTopB 1 6 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) = r_1_7 := r_1_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_6_7_eq

noncomputable def o_1_6_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+6)) r_1_8)
theorem o_1_6_8_eq : o_1_6_8 = raisedTopB 1 6 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_6_8_eq

noncomputable def o_1_7_7 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+7)) r_1_7)
theorem o_1_7_7_eq : o_1_7_7 = raisedTopB 1 7 (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 7 LatticeNums.g1 LatticeNums.u1) = r_1_7 := r_1_7_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_7_7_eq

noncomputable def o_1_7_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+7)) r_1_8)
theorem o_1_7_8_eq : o_1_7_8 = raisedTopB 1 7 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_7_8_eq

noncomputable def o_1_8_8 := kernelNat% (shift 9 6 (fun _ x ↦ min 8 (x+8)) r_1_8)
theorem o_1_8_8_eq : o_1_8_8 = raisedTopB 1 8 (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) := by
  have e : EdenReads.permute (EdenBaseFast.cut 1+1) (5+1)
      (rimB 1 0 8 LatticeNums.g1 LatticeNums.u1) = r_1_8 := r_1_8_eq.symm
  rw [raisedTopB,e]
  decide +kernel
#print axioms o_1_8_8_eq

end Wide.Trace.Saved
