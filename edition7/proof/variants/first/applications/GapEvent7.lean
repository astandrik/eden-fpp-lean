import Hole7

/-! The deterministic detour mechanism survives on a positive-measure
cylinder, even inside any event of mass at least 0.99999. -/
noncomputable section
namespace V7Hole
open IndependentAxis ProbabilityTheory MeasureTheory Real Set
set_option autoImplicit false
set_option maxHeartbeats 5600000
set_option maxRecDepth 32000

local instance : IsProbabilityMeasure (expMeasure 1) :=
  isProbabilityMeasure_expMeasure (by norm_num)
local instance : IsProbabilityMeasure law := IndependentAxis.probability

theorem cdfValue {t : ℝ} (ht : 0 ≤ t) :
    (expMeasure 1).real (Iic t) = 1-exp (-t) := by
  rw [← cdf_eq_real, cdf_expMeasure_eq (by norm_num : (0:ℝ)<1) t,if_pos ht,one_mul]

theorem longValue : (expMeasure 1).real (Ioi 1) = exp (-1) := by
  rw [← compl_Iic,probReal_compl_eq_one_sub measurableSet_Iic,cdfValue (by norm_num)]
  ring

theorem product :
    law.real trap = exp (-1)^4 * (1-exp (-(1/4)))^4 := by
  have measurable (e : Edge) : MeasurableSet (priceSet e) := by
    unfold priceSet
    split
    · exact measurableSet_Ioi
    · exact measurableSet_Iic
  rw [measureReal_def]
  have eq : law trap = ∏ e ∈ slow ∪ fast, expMeasure 1 (priceSet e) :=
    Measure.infinitePi_pi (X:=fun _ : Edge ↦ ℝ) (fun _ ↦ expMeasure 1)
      (s:=slow ∪ fast) (t:=priceSet) (fun e _ ↦ measurable e)
  rw [eq, ENNReal.toReal_prod, Finset.prod_union counts.2.2]
  have a : ∏ e ∈ slow, (expMeasure 1 (priceSet e)).toReal = exp (-1)^4 := by
    calc
      _ = ∏ _e ∈ slow, exp (-1) := by
        apply Finset.prod_congr rfl
        intro e he
        rw [priceSet,if_pos he,← measureReal_def,longValue]
      _ = _ := by rw [Finset.prod_const, counts.1]
  have b : ∏ e ∈ fast, (expMeasure 1 (priceSet e)).toReal = (1-exp (-(1/4)))^4 := by
    calc
      _ = ∏ _e ∈ fast, (1-exp (-(1/4))) := by
        apply Finset.prod_congr rfl
        intro e he
        have nots : e ∉ slow := fun h ↦ Finset.disjoint_left.mp counts.2.2 h he
        rw [priceSet,if_neg nots,← measureReal_def,cdfValue (by norm_num)]
      _ = _ := by rw [Finset.prod_const,counts.2.1]
  exact congrArg₂ (· * ·) a b

theorem sizeable : (1:ℝ)/10^5 < law.real trap := by
  rw [product]
  have l : (3:ℝ)/4 ≤ exp (-(1/4)) := by
    linarith only [add_one_le_exp (-(1/4))]
  have a : (3:ℝ)/10 ≤ exp (-1) := by
    calc
      _ ≤ ((3:ℝ)/4)^4 := by norm_num
      _ ≤ exp (-(1/4))^4 := by gcongr
      _ = exp (-1) := by rw [← Real.exp_nat_mul];norm_num
  have b : (1:ℝ)/5 ≤ 1-exp (-(1/4)) := by
    rw [Real.exp_neg]
    have y : (5:ℝ)/4 ≤ exp (1/4) := by linarith only [add_one_le_exp (1/4)]
    have z := one_div_le_one_div_of_le (by norm_num : (0:ℝ)<5/4) y
    rw [one_div] at z
    linarith only [z]
  calc
    _ < (3/10:ℝ)^4 * (1/5:ℝ)^4 := by norm_num
    _ ≤ _ := by gcongr

def dropped : Set IndependentAxis.Field :=
  {w | passage 2 w ≤ 1 ∧ 1 < passage 1 w}

theorem positive_probability : (1:ℝ)/10^5 < law.real dropped := by
  refine sizeable.trans_le ?_
  rw [measureReal_def,measureReal_def]
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  exact measure_mono_ae gap

theorem persists {S : Set IndependentAxis.Field} (hs : MeasurableSet S)
    (hp : 1-1/10^5 ≤ law.real S) :
    ∃ w ∈ S, passage 2 w ≤ 1 ∧ 1 < passage 1 w := by
  by_contra hn
  have sub : dropped ⊆ Sᶜ := fun w hw hs' ↦ hn ⟨w,hs',hw⟩
  have h := positive_probability.trans_le (measureReal_mono sub)
  rw [probReal_compl_eq_one_sub hs] at h
  linarith only [h,hp]

end V7Hole
#check V7Hole.persists
#print axioms V7Hole.product
#print axioms V7Hole.sizeable
#print axioms V7Hole.positive_probability
#print axioms V7Hole.persists
