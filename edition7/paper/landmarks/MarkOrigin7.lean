import MarkOne7

/-! A direct estimate at the origin. The original lower threshold at distance
one is so small that four coordinate marginals already suffice. -/
noncomputable section
namespace Scheduled7
open EdenDistance Real MeasureTheory ProbabilityTheory V7Front IndependentAxis Set
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 24000
local instance : IsProbabilityMeasure law := IndependentAxis.probability
local instance : IsProbabilityMeasure (expMeasure 1) :=
  isProbabilityMeasure_expMeasure (by norm_num)

def tiny : ℝ := 1/2^27
abbrev Bond := graph.edgeSet
def atZero (v : Site) (h : graph.Adj v (0,0)) : Bond := ⟨s(v,(0,0)),h⟩
def fan : Finset Bond :=
  {atZero (1,0) (by norm_num [graph]), atZero (-1,0) (by norm_num [graph]),
   atZero (0,1) (by norm_num [graph]), atZero (0,-1) (by norm_num [graph])}
def slowFan : Set IndependentAxis.Field :=
  Set.pi (↑fan : Set Bond) (fun _ => Ioi tiny)

theorem first_threshold {m : ℝ} (hm : 0 < m) (lo : m ≤ EdenAxis.mu) :
    EdenDistance.lower m budget 1 ≤ tiny := by
  have one : m ≤ 1 := lo.trans baseline.2.2
  refine (earlier (by decide : 0<(1:ℕ)) hm one budget_pos budget_le).trans ?_
  have l : 21 * log 2 ≤ lineLog budget 1 := by
    have t := Real.log_le_log (show (0:ℝ)<2^21 by norm_num) (show (2:ℝ)^21 ≤ 8*400000 by norm_num)
    rw [log_pow,log_mul (by norm_num) (by norm_num)] at t
    unfold lineLog pointLog budget
    norm_num at t ⊢
    exact t
  have g : 5 ≤ √(2*lineLog budget 1) := by
    apply (le_sqrt (by norm_num) (by linarith only [l,Real.log_two_gt_d9])).mpr
    linarith only [l,Real.log_two_gt_d9]
  have e : tiny = exp (-(27 * log 2)) := by
    rw [show (27:ℝ) * log 2 = log ((2:ℝ)^27) by rw [log_pow];norm_num,
      Real.exp_neg,Real.exp_log (by norm_num : (0:ℝ)<2^27),tiny,one_div]
  rw [EdenDistance.lower,V7Formula.shapeA (by decide) zero_lt_one
       (lineLog_pos (by decide) budget_pos budget_le),e]
  simp only [Nat.cast_one,one_mul,div_one,mul_one]
  exact exp_le_exp.mpr (by linarith only [l,g,Real.log_two_lt_d9])

theorem fan_all {v : Site} (h : graph.Adj v (0,0)) : atZero v h ∈ fan := by
  obtain ⟨x,y⟩ := v
  have d : |x-(0:ℤ)| + |y-(0:ℤ)| = 1 := h
  rw [abs_eq_max_neg,abs_eq_max_neg] at d
  have cases : (x=1 ∧ y=0) ∨ (x= -1 ∧ y=0) ∨ (x=0 ∧ y=1) ∨ (x=0 ∧ y= -1) := by omega
  rcases cases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    simp [fan]

theorem cylinder :
    MeasurableSet slowFan ∧ 1-fee/2 ≤ law.real slowFan := by
  have l : (expMeasure 1).real (Iic tiny) = 1-exp (-tiny) := by
    rw [← cdf_eq_real, cdf_expMeasure_eq (by norm_num : (0:ℝ)<1) tiny,
      if_pos (by norm_num [tiny] : 0 ≤ tiny),one_mul]
  have a : (expMeasure 1).real (Ioi tiny) = exp (-tiny) := by
    rw [← compl_Iic,probReal_compl_eq_one_sub measurableSet_Iic,l]
    ring
  have count : fan.card = 4 := by decide +kernel
  refine ⟨MeasurableSet.pi (Finset.countable_toSet fan) (fun _ _ => measurableSet_Ioi),?_⟩
  have value : law slowFan = ∏ _e ∈ fan, expMeasure 1 (Ioi tiny) :=
    Measure.infinitePi_pi (X:=fun _ : Bond ↦ ℝ) (fun _ ↦ expMeasure 1)
      (s:=fan) (t:=fun _ => Ioi tiny) (fun _ _ ↦ measurableSet_Ioi)
  rw [measureReal_def,value,ENNReal.toReal_prod,Finset.prod_const,count]
  change 1-fee/2 ≤ ((expMeasure 1).real (Ioi tiny))^4
  rw [a,← exp_nat_mul]
  refine le_trans ?_ (add_one_le_exp _)
  norm_num [fee,tiny]

theorem exit_charge {w : IndependentAxis.Field} (hw : ∀ e, 0 < w e)
    (h : w ∈ slowFan) {a b : Site} (p : graph.Walk a b)
    (he : a = (0,0)) (hb : b ≠ (0,0)) : tiny < cost w p := by
  subst a
  cases p with
  | nil => exact False.elim (hb rfl)
  | cons e p =>
    have l : tiny < w (atZero _ e.symm) := h _ (fan_all e.symm)
    exact l.trans_le (le_add_of_nonneg_left (positive_cost hw p))

theorem front_one {m : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) :
    law.real {w | line 1 w < EdenDistance.lower m budget 1} ≤ fee/2 := by
  have e : law.real slowFanᶜ ≤ fee/2 := by
    rw [probReal_compl_eq_one_sub cylinder.1]
    linarith only [cylinder.2]
  refine le_trans ?_ e
  rw [measureReal_def,measureReal_def]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [IndependentAxis.positive,line_attained] with w hw h
  intro low high
  obtain ⟨j,p,_,eq⟩ := h 1
  have l : tiny < line 1 w := (exit_charge hw high p rfl (by simp)).trans_eq eq
  exact (first_threshold hp lo).not_gt (l.trans low)

theorem first_both {m u : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u) :
    1-(fee/2+fee) ≤ law.real {w |
      EdenDistance.lower m budget 1 ≤ line 1 w ∧ line 1 w ≤ passage 1 w ∧
      passage 1 w ≤ EdenDistance.upper u budget 1} := by
  have a := front_one hp lo
  rw [EdenBands.early_on_field] at a
  have b := late (by decide : 0 < (1:ℕ)) zero_lt_one
    (by simpa only [one_mul] using straight_mean 1) z_pos
  rw [fee_eq] at b
  refine (EdenBands.window a b).trans (measureReal_mono ?_)
  rintro w ⟨l,p,r⟩
  exact ⟨l,p,r.trans (late_rebate.trans (initial_charge (hp.trans_le (lo.trans hi))))⟩

#print axioms first_threshold
#print axioms cylinder
#print axioms front_one
#print axioms first_both
end Scheduled7
