import UpperBellman

/-! A selected exponential race gives a local multiplicative inequality on the
original independent undirected bond field. The cap is kept for finite thresholds. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace ProbabilityTheory EdenAxis EdenUpper
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

variable {E : Type} [Fintype E] {η : ℝ} {u : E → Edge}

lemma hold_exp (a : ℝ) (ha : 0 < a) (v : ℝ) :
    IntegrableOn (fun s ↦ exp (-a*s)*v) (Ioi (0 : ℝ)) ∧
    (∫ s in Ioi (0 : ℝ), exp (-a*s)*v) = v/a := by
  refine ⟨(integrableOn_exp_mul_Ioi (neg_neg_of_pos ha) 0).mul_const v, ?_⟩
  rw [integral_mul_const, integral_exp_mul_Ioi (neg_neg_of_pos ha), mul_zero, exp_zero]
  ring

lemma pos_rate [Nonempty E] (hη : η < 1) : 0 < (Fintype.card E:ℝ) - η := by
  have one : (1:ℝ) ≤ Fintype.card E := by
    exact_mod_cast (show 1 ≤ Fintype.card E from Fintype.card_pos)
  exact sub_pos.mpr (hη.trans_le one)

lemma sector_exp [DecidableEq E] (hη : η < 1) (i : E) (g v : (E → ℝ) → ℝ)
    (hv : BM v) (gn : ∀ w, 0 ≤ g w)
    (step : ∀ t : ℝ, 0 < t → ∀ w : E → ℝ, g (start Finset.univ i t w) ≤ exp (η*t) * v w) :
    (∫ t in Ioi (0 : ℝ), exp (-(Fintype.card E:ℝ)*t) *
      ∫ w, g (start Finset.univ i t w) ∂EdenTensor.law E) ≤
      (∫ w, v w ∂EdenTensor.law E) / ((Fintype.card E:ℝ)-η) := by
  have : Nonempty E := ⟨i⟩
  have hd := pos_rate (E := E) hη
  obtain ⟨hi,he⟩ := hold_exp _ hd (∫ w, v w ∂EdenTensor.law E)
  rw [← he]
  refine integral_mono_of_nonneg ?_ hi ?_
  · filter_upwards with t
    exact mul_nonneg (exp_pos _).le (integral_nonneg (fun _ ↦ gn _))
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  change _ ≤ exp (-((Fintype.card E:ℝ)-η)*t) * _
  rw [show -((Fintype.card E:ℝ)-η)*t = -(Fintype.card E:ℝ)*t+η*t by ring,
      exp_add, mul_assoc, ← integral_const_mul (exp (η*t))]
  exact mul_le_mul_of_nonneg_left (integral_mono_of_nonneg
    (Eventually.of_forall fun _ ↦ gn _) ((hv.integrable (EdenTensor.law E)).const_mul _)
    (Eventually.of_forall (step t ht))) (exp_pos _).le

lemma race_exp [Nonempty E] [DecidableEq E] (hη : η < 1)
    (g : (E → ℝ) → ℝ) (v : E → (E → ℝ) → ℝ)
    (hg : BM g) (hv : ∀ i, BM (v i)) (gn : ∀ w, 0 ≤ g w)
    (step : ∀ i, ∀ t : ℝ, 0 < t → ∀ w, g (start Finset.univ i t w) ≤ exp (η*t) * v i w) :
    ((Fintype.card E:ℝ)-η) * (∫ w, g w ∂EdenTensor.law E) ≤
      ∑ i, ∫ w, v i w ∂EdenTensor.law E := by
  have hd := pos_rate (E := E) hη
  rw [first_event Finset.univ Finset.univ_nonempty hg,Finset.card_univ]
  have hs := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ ↦ sector_exp hη i g (v i) (hv i) gn (step i))
  refine (mul_le_mul_of_nonneg_left hs hd.le).trans ?_
  rw [← Finset.sum_div,mul_div_cancel₀ _ hd.ne']

theorem local_exp [Nonempty E] (hη : η < 1) (hu : Function.Injective u)
    (g : Sample → ℝ) (v : E → Sample → ℝ)
    (hg : BM g) (hv : ∀ i, BM (v i)) (gn : ∀ w, 0 ≤ g w)
    (step : ∀ i, ∀ t : ℝ, 0 < t → ∀ w z, Change u i t w z → g z ≤ exp (η*t) * v i w) :
    ((Fintype.card E:ℝ)-η) * (∫ w, g w ∂law) ≤ ∑ i, ∫ w, v i w ∂law := by
  classical
  have bound (y : Remainder u) :
      ((Fintype.card E:ℝ)-η) * condition u g y ≤ ∑ i, condition u (v i) y := by
    have hm : Measurable (paste u y) :=
      (paste_meas u).comp (measurable_const.prodMk measurable_id)
    exact race_exp hη (g ∘ paste u y) (fun i ↦ v i ∘ paste u y) (hg.comp hm)
      (fun i ↦ (hv i).comp hm) (fun _ ↦ gn _) (fun i t ht x ↦
        step i t ht _ _ (change_paste hu y i ht x))
  have hi := (condition_bm u hg).integrable (rest u)
  have hj (i : E) : Integrable (condition u (v i)) (rest u) := (condition_bm u (hv i)).integrable _
  have hs := integrable_finsetSum Finset.univ (fun i _ ↦ hj i)
  have le := integral_mono (hi.const_mul ((Fintype.card E:ℝ)-η)) hs bound
  rw [integral_const_mul, condition_law hu hg, integral_finsetSum _ (fun i _ ↦ hj i)] at le
  simpa only [condition_law hu (hv _)] using le

#print axioms EdenT2.local_exp

end EdenT2
end

