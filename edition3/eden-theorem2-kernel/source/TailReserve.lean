import NumericalTails

/-! Conservative upper envelopes at the same thresholds. These use the actual
number of advances and a separately chosen tilt for each point event. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

namespace Reserve

def rate : ℝ := 6094574296/10^12
def startup : ℝ := 69667/10^6
def eta : ℝ := 14/1000
def qside : ℝ := 304731416/10^5
def qcap : ℝ := 30473142/10^4
def qline : ℝ := 60946196/10^4

theorem cert (x r v : ℝ) (hx : 0 ≤ x) (hr : 0 < r)
    (ht : r ≤ ∑ i ∈ Finset.range 12, (x/64)^i / (i.factorial:ℝ))
    (hv : 1 / r^64 ≤ v) : exp (-x) ≤ v := by
  have cmp := ht.trans (Real.sum_le_exp_of_nonneg (by positivity) 12)
  have he := pow_le_pow_left₀ hr.le cmp 64
  rw [← Real.exp_nat_mul,show ((64:ℕ):ℝ)*(x/64)=x by norm_num;ring] at he
  rw [Real.exp_neg,← one_div]
  exact (one_div_le_one_div_of_le (by positivity) he).trans hv

lemma improved_unit : (31441037 / 31250000 : ℝ) ≤ exp rate := by
  refine le_trans ?_ (Real.sum_le_exp_of_nonneg (by norm_num [rate]) 6)
  norm_num [rate,Finset.sum_range_succ,Nat.factorial]

lemma improved_start :
    ((1+(14/1000:ℝ)*(1390000000/1000000000))/(1+(14/1000)*(430000000/1000000000))) /
       (1-14/1000)^4 ≤ exp startup := by
  refine le_trans ?_ (Real.sum_le_exp_of_nonneg (by norm_num [startup]) 6)
  norm_num [startup,Finset.sum_range_succ,Nat.factorial]

lemma improved_budget {u : ℝ}
    (hu : u ≤ 1 + (14/1000)*(1390000000/1000000000)) (k : ℕ) :
    (((31441037 / 31250000 : ℝ)^k / (1 + (14/1000)*(430000000/1000000000))) * u) /
       (1-14/1000)^4 ≤ exp (k*rate+startup) := by
  have setup : (u / (1+(14/1000)*(430000000/1000000000))) / (1-14/1000)^4 ≤ exp startup :=
    (div_le_div_of_nonneg_right (div_le_div_of_nonneg_right hu (by norm_num)) (by norm_num)).trans
      improved_start
  rw [Real.exp_add,Real.exp_nat_mul]
  have first := mul_le_mul_of_nonneg_left setup
    (show 0 ≤ (31441037 / 31250000 : ℝ)^k by positivity)
  have last := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) improved_unit k)
    (Real.exp_pos startup).le
  exact le_trans (le_of_eq (by ring)) (first.trans last)

theorem moment (paid : TiltVerified) (k : ℕ) {u : ℝ} (hu : 0 ≤ u) :
    (∫ w, exp (eta * min u (line (k+4) w)) ∂law) ≤ exp ((k:ℝ)*rate + startup) := by
  obtain ⟨sites,V,rows,rg,lead,flat⟩ := paid
  have cmp := line_moment (η := 14/1000) (ρ := 31441037/31250000)
    (low := 1+(14/1000)*(430000000/1000000000)) (N := u)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) hu
    (fun i ↦ (rg i).1) rows lead EdenMoment.seed flat k
  exact cmp.trans (improved_budget (rg EdenMoment.seed).2 k)

theorem line_bound (paid : TiltVerified) (x : ℝ) (hx : 0 ≤ x) :
    law.real {w | x ≤ line 1000000 w} ≤ exp (qline-eta*x) := by
  apply min_prob
  refine ⟨measurable_const.mul (measurable_const.min (line_measurable _)),
    cap_exp (line_measurable _) (by norm_num [eta]) _,?_⟩
  exact (moment paid 999996 hx).trans (exp_le_exp.mpr (by norm_num [rate,startup,qline]))

theorem cap_limit {H : ℕ} {u : ℝ} (hu : 0 ≤ u) (paid : TiltVerified)
    (exc : eta*u + (13728496/10000000*u - H*(527632742082371917/10^18)) - qcap ≤ -(2077/100)) :
    Budget (fun w ↦ eta*min u (U 499997 H w)) qcap := by
  refine clipped_side 499997 H (Q := qside) (by norm_num [eta]) ?_ ?_
  · exact (moment paid 499993 hu).trans (exp_le_exp.mpr (by norm_num [rate,startup,qside]))
  have h : exp qside ≤ (99999/100000)*exp qcap := by
    have e : exp (qside-qcap) ≤ (99999/100000:ℝ) := by
      rw [← neg_sub qcap,exp_neg,← one_div]
      exact (one_div_le_one_div_of_le (by norm_num [qside,qcap])
        (add_one_le_exp (qcap-qside))).trans (by norm_num [qcap,qside])
    rw [exp_sub] at e
    exact (div_le_iff₀ (exp_pos _)).mp e
  have cmp : eta*u+(13728496/10000000*u-H*log (100/59))-qcap ≤ -(2077/100) := by
    linarith only [exc,mul_le_mul_of_nonneg_left EdenTails.theta_bound.le (Nat.cast_nonneg H)]
  have hi := (exp_le_exp.mpr cmp).trans EdenCalc.certtiny
  rw [exp_sub] at hi
  have hi' := (div_le_iff₀ (exp_pos _)).mp hi
  rw [exp_add] at hi'
  unfold risk
  linarith only [hi',h,exp_pos qcap]

def neg (s : ℝ) := s/(1-s)
def mix (s : ℝ) := 2*eta/(2*eta+s+neg s)
def residual (x s w : ℝ) :=
  mix s * (neg s*7+w) + (1-mix s)*(2*qcap) - mix s*s*x

theorem point_bound (paid : TiltVerified) (H : ℕ) {x u s w : ℝ} (hu : 0 ≤ u)
    (hs : 0 ≤ s) (h1 : s < 1)
    (exc : eta*u + (13728496/10000000*u - H*(527632742082371917/10^18)) - qcap ≤ -(2077/100))
    (kernel : exp (-w) ≤ 1/(1+H*(neg s*(5144/10000)))) :
    law.real {ω | x ≤ point 1000000 ω} ≤
      exp (residual x s w) + 2 * exp (qcap-eta*u) := by
  have ht : 0 ≤ neg s := div_nonneg hs (sub_nonneg.mpr h1.le)
  have he : 0 < eta := by norm_num [eta]
  have den : 0 < 2*eta+s+neg s := by positivity
  have hmix : 0 ≤ mix s := by unfold mix;positivity
  have upper : mix s ≤ 1 := by rw [mix,div_le_iff₀ den];linarith
  have balance : mix s*((s+neg s)/2) = (1-mix s)*eta := by
    unfold mix
    field_simp
    ring
  have lim : exp (neg s*7)*(1 + H*(neg s*(5144/10000))) ≤ exp (neg s*7+w) := by
    rw [exp_neg,one_div,inv_le_inv₀ (exp_pos _) (by positivity)] at kernel
    rw [exp_add]
    exact mul_le_mul_of_nonneg_left kernel (exp_pos _).le
  exact late_point 499997 H x hs h1 (t := neg s) rfl hmix upper balance lim (cap_limit hu paid exc)

#print axioms EdenT2.Reserve.point_bound
#print axioms EdenT2.Reserve.line_bound
end Reserve

end EdenT2
end

