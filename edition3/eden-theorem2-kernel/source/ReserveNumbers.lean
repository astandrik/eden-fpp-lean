import TailReserve

/-! A second calculation using threshold-specific parameters.
The rational proposals are independently checked in the kernel. -/
namespace EdenT2.Reserve
open Real MeasureTheory EdenAxis
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 8192

theorem p439102 (valid : TiltVerified) :
    law.real {ω | 439102 ≤ point 1000000 ω} ≤ 4839773361/10^12 := by
  have kern : exp (-(307373/40000)) ≤ 1/(1+(569112:ℝ)*(neg (921/125000)*(5144/10000))) := by
    apply cert _ (112757304827713/100000000000000) _ <;>
      norm_num [neg,Finset.sum_range_succ,Nat.factorial]
  have first : exp (-(35381343744859/6636782590000)) ≤ 48387502396426/10^16 := by
    apply cert _ (108686610149287/100000000000000) _ <;>
      norm_num [Finset.sum_range_succ,Nat.factorial]
  have second : exp (-(72429/5000)) ≤ 5115604893/10^16 := by
    apply cert _ (125400273722073/100000000000000) _ <;>
      norm_num [Finset.sum_range_succ,Nat.factorial]
  refine (point_bound valid 569112 (x := 439102) (s := 921/125000) (u := 218700) (w := 307373/40000)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num [eta,qcap]) kern).trans ?_
  rw [show residual 439102 (921/125000) (307373/40000) = -(35381343744859/6636782590000) by
         norm_num [residual,mix,neg,qcap,eta],
      show qcap - eta*218700 = -(72429/5000) by norm_num [qcap,eta]]
  exact (add_le_add first (mul_le_mul_of_nonneg_left second (by norm_num : (0:ℝ) ≤ 2))).trans
    (by norm_num)

theorem p439165 (valid : TiltVerified) :
    law.real {ω | 439165 ≤ point 1000000 ω} ≤ 3567489757/10^12 := by
  have kern : exp (-(307899/40000)) ≤ 1/(1+(569177:ℝ)*(neg (933/125000)*(5144/10000))) := by
    apply cert _ (112780475310513/100000000000000) _ <;>
      norm_num [neg,Finset.sum_range_succ,Nat.factorial]
  have first : exp (-(5367285751743/952305730000)) ≤ 35667687758295/10^16 := by
    apply cert _ (6825362486357/6250000000000) _ <;>
      norm_num [Finset.sum_range_succ,Nat.factorial]
  have second : exp (-(74179/5000)) ≤ 3604905840/10^16 := by
    apply cert _ (63043967539589/50000000000000) _ <;>
      norm_num [Finset.sum_range_succ,Nat.factorial]
  refine (point_bound valid 569177 (x := 439165) (s := 933/125000) (u := 218725) (w := 307899/40000)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num [eta,qcap]) kern).trans ?_
  rw [show residual 439165 (933/125000) (307899/40000) = -(5367285751743/952305730000) by
         norm_num [residual,mix,neg,qcap,eta],
      show qcap - eta*218725 = -(74179/5000) by norm_num [qcap,eta]]
  exact (add_le_add first (mul_le_mul_of_nonneg_left second (by norm_num : (0:ℝ) ≤ 2))).trans
    (by norm_num)

theorem p440165 (valid : TiltVerified) :
    law.real {ω | 440165 ≤ point 1000000 ω} ≤ 20475369/10^12 := by
  have kern : exp (-(7878803/1000000)) ≤ 1/(1+(570163:ℝ)*(neg (223/25000)*(5144/10000))) := by
    apply cert _ (113100463681659/100000000000000) _ <;>
      norm_num [neg,Finset.sum_range_succ,Nat.factorial]
  have first : exp (-(438709594817/40634530000)) ≤ 204715851316/10^16 := by
    apply cert _ (118375890278263/100000000000000) _ <;>
      norm_num [Finset.sum_range_succ,Nat.factorial]
  have second : exp (-(100429/5000)) ≤ 18916810/10^16 := by
    apply cert _ (27373431742597/20000000000000) _ <;>
      norm_num [Finset.sum_range_succ,Nat.factorial]
  refine (point_bound valid 570163 (x := 440165) (s := 223/25000) (u := 219100) (w := 7878803/1000000)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num [eta,qcap]) kern).trans ?_
  rw [show residual 440165 (223/25000) (7878803/1000000) = -(438709594817/40634530000) by
         norm_num [residual,mix,neg,qcap,eta],
      show qcap - eta*219100 = -(100429/5000) by norm_num [qcap,eta]]
  exact (add_le_add first (mul_le_mul_of_nonneg_left second (by norm_num : (0:ℝ) ≤ 2))).trans
    (by norm_num)

theorem l435712 (valid : TiltVerified) :
    law.real {w | 435712 ≤ line 1000000 w} ≤ 4755754122/10^12 := by
  refine (line_bound valid _ (by norm_num)).trans ?_
  rw [← neg_sub]
  apply cert _ (108715995497057/100000000000000) _ <;>
    norm_num [eta,qline,Finset.sum_range_succ,Nat.factorial]

theorem l435810 (valid : TiltVerified) :
    law.real {w | 435810 ≤ line 1000000 w} ≤ 1206055696/10^12 := by
  refine (line_bound valid _ (by norm_num)).trans ?_
  rw [← neg_sub]
  apply cert _ (111071755231871/100000000000000) _ <;>
    norm_num [eta,qline,Finset.sum_range_succ,Nat.factorial]

theorem l436800 (valid : TiltVerified) :
    law.real {w | 436800 ≤ line 1000000 w} ≤ 1154/10^12 := by
  refine (line_bound valid _ (by norm_num)).trans ?_
  rw [← neg_sub]
  apply cert _ (34482245723557/25000000000000) _ <;>
    norm_num [eta,qline,Finset.sum_range_succ,Nat.factorial]

theorem original_rate :
    law.real {w | line 1000000 w ≤ 384327} ≤ 81075287/10^12 := by
  refine (EdenTails.line_early _ _).trans ?_
  have h : exp (-(9420132371917/10^12:ℝ)) ≤ 81075287/10^12 := by
    apply cert _ (11585735710491/10000000000000) _ <;>
      norm_num [Finset.sum_range_succ,Nat.factorial]
  refine (exp_le_exp.mpr ?_).trans h
  refine le_trans (b := 137285/100000 * 384327 - (1000000:ℝ)*log (100/59)) ?_ ?_
  · norm_num
  · linarith only [EdenTails.theta_bound]

end
end EdenT2.Reserve
#print axioms EdenT2.Reserve.p439102
#print axioms EdenT2.Reserve.p439165
#print axioms EdenT2.Reserve.p440165
#print axioms EdenT2.Reserve.l435712
#print axioms EdenT2.Reserve.l435810
#print axioms EdenT2.Reserve.l436800
#print axioms EdenT2.Reserve.original_rate
