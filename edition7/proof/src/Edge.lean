import Gamma
import AhlbergHoffman.Strict.Improvement.Obligations.EntropyTensorization
open MeasureTheory ProbabilityTheory Set Real Filter Topology
open AhlbergHoffman.Strict.Improvement
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open scoped ENNReal
noncomputable section
namespace EdenTensor

/-- Unit-rate exponential on all real labels. Negative coordinates are null. -/
def rho : Measure ℝ := expMeasure 1
instance : IsProbabilityMeasure rho := isProbabilityMeasure_expMeasure (by norm_num)

lemma exp_density (f : ℝ → ℝ) :
    (fun x => (exponentialPDF 1 x).toReal • f x) =
    (Ici (0:ℝ)).indicator (fun x => exp (-x)*f x) := by
  ext x
  by_cases hx : 0 ≤ x
  · rw [indicator_of_mem (mem_Ici.mpr hx)]
    simp [exponentialPDF_of_nonneg hx, (exp_pos (-x)).le]
  · rw [indicator_of_notMem (notMem_Ici.mpr (not_le.mp hx))]
    simp [exponentialPDF_of_neg (not_le.mp hx)]

lemma rhoIntegral (f : ℝ → ℝ) :
    (∫ x, f x ∂rho) = ∫ x in Ici (0:ℝ), exp (-x)*f x := by
  change (∫ x, f x ∂(volume.withDensity (exponentialPDF 1))) = _
  rw [integral_withDensity_eq_integral_toReal_smul (show Measurable (exponentialPDF 1) from (measurable_exponentialPDFReal 1).ennreal_ofReal)
    (Eventually.of_forall (fun _ => ENNReal.ofReal_lt_top)), exp_density, integral_indicator measurableSet_Ici]

lemma rhoIntegrable (f : ℝ → ℝ) :
    Integrable f rho ↔ IntegrableOn (fun x => exp (-x)*f x) (Ici (0:ℝ)) := by
  change Integrable f (volume.withDensity (exponentialPDF 1)) ↔ _
  rw [integrable_withDensity_iff_integrable_smul' (show Measurable (exponentialPDF 1) from (measurable_exponentialPDFReal 1).ennreal_ofReal)
    (Eventually.of_forall (fun _ => ENNReal.ofReal_lt_top)), exp_density, integrable_indicator_iff measurableSet_Ici]

lemma split_exp (f g : ℝ → ℝ) (a c : ℝ) (ha : 0 ≤ a) (hc : Continuous g)
    (left : ∀ x, 0 ≤ x → x < a → exp (-x)*f x = g x)
    (right : ∀ x, a ≤ x → f x = c) :
    (∫ x, f x ∂rho) = (∫ x in (0:ℝ)..a, g x) + exp (-a)*c := by
  let k := fun x => exp (-x)*f x
  have L : EqOn k g (Ico 0 a) := fun x hx => left x hx.1 hx.2
  have R : EqOn k (fun x => exp (-x)*c) (Ici a) := by
    intro x hx
    simp [k,right x hx]
  have il : IntegrableOn k (Ico 0 a) :=
    ((hc.integrableOn_Icc).mono_set Ico_subset_Icc_self).congr_fun L.symm measurableSet_Ico
  have ir : IntegrableOn k (Ici a) := by
    refine IntegrableOn.congr_fun ?_ R.symm measurableSet_Ici
    rw [integrableOn_Ici_iff_integrableOn_Ioi]
    exact (integrableOn_exp_neg_Ioi a).mul_const c
  have dis : Disjoint (Ico 0 a) (Ici a) := disjoint_left.mpr fun x hx hy => (not_le.mpr hx.2) hy
  rw [rhoIntegral, ← Ico_union_Ici_eq_Ici ha]
  change (∫ x in Ico 0 a ∪ Ici a, k x) = _
  rw [setIntegral_union dis measurableSet_Ici il ir,
      setIntegral_congr_fun measurableSet_Ico L, setIntegral_congr_fun measurableSet_Ici R,
      integral_Ico_eq_integral_Ioc, ← intervalIntegral.integral_of_le ha,
      integral_Ici_eq_integral_Ioi, integral_mul_const, integral_exp_neg_Ioi]

lemma Icalc (r a : ℝ) (hr : 0 < r) :
    (∫ x in (0:ℝ)..a, x*exp (-r*x)) = (1-exp (-r*a)-r*a*exp (-r*a))/r^2 := by
  have hd : ∀ x ∈ uIcc (0:ℝ) a, HasDerivAt
      (fun z => (1-exp (-r*z)-r*z*exp (-r*z))/r^2)
      (x*exp (-r*x)) x := by
    intro x _
    have d := (hasDerivAt_id' x).const_mul (-r)
    convert! (((d.exp.const_sub 1).sub (((hasDerivAt_id' x).const_mul r).mul d.exp)).div_const (r^2)) using 1
    field_simp
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (by exact (by fun_prop : Continuous (fun x => x*exp (-r*x))).intervalIntegrable _ _)]
  simp

lemma Zcalc (r a : ℝ) (hr : 0 < r) :
    (∫ x in (0:ℝ)..a, exp (-r*x)) = (1-exp (-r*a))/r := by
  have hd : ∀ x ∈ uIcc (0:ℝ) a, HasDerivAt (fun z => (1-exp (-r*z))/r) (exp (-r*x)) x := by
    intro x _
    have d := (hasDerivAt_id' x).const_mul (-r)
    convert! (d.exp.const_sub 1).div_const r using 1
    field_simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (by exact (by fun_prop : Continuous (fun x => exp (-r*x))).intervalIntegrable _ _)]
  simp

def base (a x : ℝ) : ℝ := min (max x 0) a
def coef (t : ℝ) := t+(1-t)*log (1-t)

lemma coef_pos {t : ℝ} (ht : t < 1) : 0 ≤ coef t := by
  have hp := sub_pos.mpr ht
  have b := mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos (inv_pos.mpr hp)) hp.le
  rw [Real.log_inv, mul_sub, mul_inv_cancel₀ hp.ne'] at b
  unfold coef
  linarith

lemma edge_integrals (a t : ℝ) (ha : 0 ≤ a) (ht : t < 1) :
    let r := 1-t
    let u := exp (-r*a)
    let I := (1-u-r*a*u)/r^2
    let Z := (1-t*u)/r
    (∫ x, exp (t*base a x) ∂rho) = Z ∧
    (∫ x, base a x * exp (t*base a x) ∂rho) = I+a*u ∧
    (∫ x, (if max x 0 < a then max x 0 else 0)*exp (t*base a x) ∂rho) = I := by
  let r := 1-t
  have hr : 0 < r := sub_pos.mpr ht
  have left (x : ℝ) (hx : 0 ≤ x) (hxa : x < a) : base a x = x :=
    by simp [base,max_eq_left hx,min_eq_left hxa.le]
  have right (x : ℝ) (hx : a ≤ x) : base a x = a :=
    by simp [base,min_eq_right (hx.trans (le_max_left _ _))]
  have e (x : ℝ) : exp (-x)*exp (t*x) = exp (-r*x) := by
    rw [← Real.exp_add, show -x+t*x= -r*x by unfold r;ring]
  refine ⟨?_,?_,?_⟩
  · rw [split_exp _ (fun x => exp (-r*x)) a (exp (t*a)) ha (by fun_prop)
      (by intro x hx hxa; rw [left x hx hxa,e]) (by intro x hx;rw [right x hx]),Zcalc r a hr,e]
    change (1-exp (-r*a))/r+exp (-r*a) = (1-t*exp (-r*a))/r
    have hh : t = 1-r := by unfold r;ring
    rw [hh]
    field_simp
    ring
  · rw [split_exp _ (fun x => x*exp (-r*x)) a (a*exp (t*a)) ha (by fun_prop)
      (by intro x hx hxa; rw [left x hx hxa, mul_left_comm,e]) (by intro x hx;rw [right x hx]),
      Icalc r a hr, mul_left_comm (exp (-a)),e]
  · rw [split_exp _ (fun x => x*exp (-r*x)) a 0 ha (by fun_prop)
      (by intro x hx hxa; rw [left x hx hxa,max_eq_left hx,if_pos hxa,mul_left_comm,e])
      (by intro x hx; rw [if_neg (not_lt.mpr (hx.trans (le_max_left _ _))), zero_mul]),
      Icalc r a hr,mul_zero,add_zero]

lemma expBM {α : Type} [MeasurableSpace α] {f : α → ℝ} (hf : BM f) (t : ℝ) :
    BM (fun x => exp (t*f x)) := by
  obtain ⟨hm,C,hC⟩:=hf
  exact BM.of_bounds (measurable_exp.comp (measurable_const.mul hm)) (a:=0) (b:=exp (|t| * C))
    (fun x => ⟨(exp_pos _).le,Real.exp_le_exp.mpr <| (le_abs_self _).trans <| by
      rw [abs_mul, ← Real.norm_eq_abs (f x)]
      exact mul_le_mul_of_nonneg_left (hC x) (abs_nonneg _)⟩)

lemma ent_scale (z : ℝ → ℝ) (hz : BM z) (m K : ℝ) (hm : 0 < m)
    (hl : 0 < K) (hk : ∀ x, K ≤ z x) :
    ent rho (fun x => m*z x) = m*ent rho z := by
  have int1 := (hz.mul (BM.const (log m))).integrable rho
  have int2 := (hz.mul (hz.log hl hk)).integrable rho
  have intp : 0 < ∫ x, z x ∂rho := hl.trans_le (by
    simpa using integral_mono (integrable_const K) (hz.integrable rho) hk)
  unfold ent
  simp_rw [Real.log_mul hm.ne' (hl.trans_le (hk _)).ne', mul_assoc m, mul_add (z _) (log m)]
  rw [integral_const_mul, integral_add int1 int2,integral_mul_const,
    integral_const_mul, Real.log_mul hm.ne' intp.ne']
  ring

theorem single_edge (c a t : ℝ) (ha : 0 ≤ a) (ht : t < 1) :
    ent rho (fun x => exp (t*(c+base a x))) ≤
      coef t * ∫ x, (if max x 0 < a then max x 0 else 0)*exp (t*(c+base a x)) ∂rho := by
  have bounds (x : ℝ) : 0 ≤ base a x ∧ base a x ≤ a :=
    ⟨le_min (le_max_right _ _) ha, min_le_right _ _⟩
  have hb : BM (base a) := BM.of_bounds (by unfold base; fun_prop) bounds
  have tight (x : ℝ) : exp (min 0 (t*a)) ≤ exp (t*base a x) := by
    apply Real.exp_le_exp.mpr
    rcases le_total 0 t with hp|hn
    · exact (min_le_left _ _).trans (mul_nonneg hp (bounds x).1)
    · exact (min_le_right _ _).trans (mul_le_mul_of_nonpos_left (bounds x).2 hn)
  have he := edge_integrals a t ha ht
  dsimp only at he
  have step:=EdenGamma.one_edge (1-t) a (sub_pos.mpr ht) ha
  dsimp only at step
  rw [show 1-(1-t)=t by ring] at step
  simp_rw [mul_add t c,Real.exp_add]
  rw [ent_scale _ (expBM hb t) _ _ (exp_pos _) (exp_pos _) tight]
  simp_rw [mul_left_comm (ite _ (max _ _) 0) (exp (t*c))]
  rw [integral_const_mul, mul_left_comm (coef t)]
  apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
  unfold ent coef
  simp_rw [Real.log_exp, mul_left_comm _ t, mul_comm (exp (t*base a _)) (base a _)]
  rw [integral_const_mul,he.1,he.2.1,he.2.2]
  exact step

end EdenTensor
end

