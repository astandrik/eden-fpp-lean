import RaceModel
import Final13

/-! The contribution of a single holding time and the first-step mean inequality. -/
open EdenTensor
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenUpper

lemma hold_value {d : ℝ} (hd : 0 < d) (u : ℝ) :
    IntegrableOn (fun t ↦ exp (-d*t)*(t+u)) (Ioi (0 : ℝ)) ∧
    (∫ t in Ioi (0 : ℝ), exp (-d*t)*(t+u)) = ((1/d)+u)/d := by
  have he : (∫ t in Ioi (0 : ℝ), t * exp (-(d*t))) = (1/d)^2 := by
    have h := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := 1 + 1) (by norm_num) hd
    rw [Real.Gamma_add_one one_ne_zero,Real.Gamma_one,one_mul,mul_one,
      show (1+1:ℝ)=2 by norm_num,Real.rpow_two] at h
    simpa only [show (2-1:ℝ)=1 by norm_num,Real.rpow_one] using h
  have hi : IntegrableOn (fun t ↦ t * exp (-(d*t))) (Ioi (0:ℝ)) := by
    by_contra hn
    rw [integral_undef hn] at he
    exact (by positivity : 0 < (1/d)^2).ne he
  have hc := (integrableOn_exp_mul_Ioi (neg_neg_of_pos hd) 0).mul_const u
  have rewrite : (fun t ↦ exp (-d*t)*(t+u)) =
      (fun t ↦ t*exp (-(d*t)) + exp (-d*t)*u) := by
    ext t
    rw [mul_add,mul_comm _ t,neg_mul]
  rw [rewrite]
  refine ⟨hi.add hc,?_⟩
  rw [integral_add hi hc,he,integral_mul_const,
    integral_exp_mul_Ioi (neg_neg_of_pos hd),mul_zero,Real.exp_zero,neg_div_neg_eq]
  ring

variable {E : Type} [Fintype E] [DecidableEq E]

lemma sector_bound (i : E) (g h : (E → ℝ) → ℝ) (hh : BM h) (gn : ∀ w, 0 ≤ g w)
    (step : ∀ t : ℝ, 0 < t → ∀ w : E → ℝ, (∀ e, 0 ≤ w e) →
      g (start Finset.univ i t w) ≤ t + h w) :
    (∫ t in Ioi (0 : ℝ), exp (-(Fintype.card E:ℝ)*t) *
      ∫ w, g (start Finset.univ i t w) ∂law E) ≤
      ((1/(Fintype.card E:ℝ)) + ∫ w, h w ∂law E) / (Fintype.card E:ℝ) := by
  have : Nonempty E := ⟨i⟩
  have hd : 0 < (Fintype.card E:ℝ) := by positivity
  obtain ⟨hi,he⟩ := hold_value hd (∫ w, h w ∂law E)
  rw [← he]
  refine integral_mono_of_nonneg ?_ hi ?_
  · filter_upwards with t
    exact mul_nonneg (exp_pos _).le (integral_nonneg (fun _ ↦ gn _))
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
  have ii := integrable_const (μ := law E) t
  have hj := hh.integrable (law E)
  have he' : (∫ w, t + h w ∂law E) = t + ∫ w, h w ∂law E := by
    rw [integral_add ii hj]
    simp
  rw [← he']
  refine integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ gn _) (ii.add hj) ?_
  filter_upwards [all_positive] with w hw
  exact step t ht w hw

theorem finite_mean [Nonempty E] (g : (E → ℝ) → ℝ) (h : E → (E → ℝ) → ℝ)
    (hg : BM g) (hh : ∀ i, BM (h i)) (gn : ∀ w, 0 ≤ g w)
    (step : ∀ i, ∀ t : ℝ, 0 < t → ∀ w : E → ℝ, (∀ e, 0 ≤ w e) →
      g (start Finset.univ i t w) ≤ t + h i w) :
    (Fintype.card E:ℝ) * (∫ w, g w ∂law E) ≤ 1 + ∑ i, ∫ w, h i w ∂law E := by
  have hd : 0 < (Fintype.card E:ℝ) := by positivity
  rw [first_event Finset.univ Finset.univ_nonempty hg,Finset.card_univ]
  have hs := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ ↦ sector_bound i g (h i) (hh i) gn (step i))
  refine (mul_le_mul_of_nonneg_left hs hd.le).trans ?_
  rw [← Finset.sum_div,mul_div_cancel₀ _ hd.ne',Finset.sum_add_distrib,Finset.sum_const,
    Finset.card_univ,nsmul_eq_mul,mul_div_cancel₀ _ hd.ne']

end EdenUpper
end
