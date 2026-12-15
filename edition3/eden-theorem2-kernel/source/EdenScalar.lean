import EdenCalc

/-! Seven-term certificates suffice at the relaxed cutoffs. The line
thresholds use sixteen terms to retain the last rounded decimal. -/
namespace EdenCalc
set_option maxHeartbeats 5500000
set_option maxRecDepth 8192

theorem shortExp (x r b : ℝ) (hx : 0 ≤ x) (hr : 0 < r)
    (ht : r ≤ ∑ i ∈ Finset.range 7, (x/64)^i / (i.factorial:ℝ))
    (hb : 1 / r^64 ≤ b) : Real.exp (-x) ≤ b := by
  have h : r ≤ Real.exp (x / 64) :=
    ht.trans (Real.sum_le_exp_of_nonneg (by positivity) 7)
  have he : r^64 ≤ Real.exp x := by
    have hp := pow_le_pow_left₀ hr.le h 64
    rw [← Real.exp_nat_mul, show ((64:ℕ):ℝ) * (x / 64) = x by norm_num; ring] at hp
    exact hp
  rw [Real.exp_neg, ← one_div]
  exact (one_div_le_one_div_of_le (by positivity) he).trans hb


theorem certtiny : Real.exp (-(2077/100:ℝ)) ≤ 1/1000000000 := by
  apply shortExp _ (27667639/20000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certtiltCost : Real.exp (-(1/2000:ℝ)) ≤ 2499/2500 := by
  apply shortExp _ (100000781/100000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certmassDelay : Real.exp (-(9:ℝ)) ≤ 13/100000 := by
  apply shortExp _ (57549647/50000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certmeanCost : Real.exp (-(369/50:ℝ)) ≤ 39/62500 := by
  apply shortExp _ (112222407/100000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certkernelControl : Real.exp (-(7691/1000:ℝ)) ≤ 1/2188 := by
  apply shortExp _ (22553813/20000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certP102 : Real.exp (-(2659/500:ℝ)) ≤ 981/200000 := by
  apply shortExp _ (108664367/100000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certP165 : Real.exp (-(2811/500:ℝ)) ≤ 181/50000 := by
  apply shortExp _ (109181751/100000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certPold : Real.exp (-(2611/250:ℝ)) ≤ 59/2000000 := by
  apply shortExp _ (5886287/5000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certL712 : Real.exp (-(5309940397047/1000000000000:ℝ)) ≤ 30888883/6250000000 := by
  apply EdenTails.exp_certificate _ (67906677674197/62500000000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certL810 : Real.exp (-(6681940397047/1000000000000:ℝ)) ≤ 313335907/250000000000 := by
  apply EdenTails.exp_certificate _ (1110050287890471/1000000000000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem certLold : Real.exp (-(20541940397047/1000000000000:ℝ)) ≤ 1199/1000000000000 := by
  apply EdenTails.exp_certificate _ (137846121951123/100000000000000) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem logz : 541531/100000000 < Real.log (1+z) := by
  have h := Real.sum_range_le_log_div (x := 543/200543) (by norm_num) (by norm_num) 2
  rw [show (1+(543:ℝ)/200543)/(1-543/200543) = 1+z by norm_num [z]] at h
  norm_num [Finset.sum_range_succ] at h
  linarith only [h]

end EdenCalc
#print axioms EdenCalc.certtiny
#print axioms EdenCalc.certtiltCost
#print axioms EdenCalc.certmassDelay
#print axioms EdenCalc.certmeanCost
#print axioms EdenCalc.certkernelControl
#print axioms EdenCalc.certP102
#print axioms EdenCalc.certP165
#print axioms EdenCalc.certPold
#print axioms EdenCalc.certL712
#print axioms EdenCalc.certL810
#print axioms EdenCalc.certLold
#print axioms EdenCalc.logz
