import GammaStatic
import GeoKernel

/-! No tie-breaking convention is needed. The mass of a realization is divided
equally among its minimizing entries. This uses only the vector on that side. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

variable {ι : Type} [Fintype ι] [Nonempty ι]

def least (x : ι → ℝ) := ⨅ i, x i
def flag (i : ι) (x : ι → ℝ) : ℝ := if x i = least x then 1 else 0
def share (i : ι) (x : ι → ℝ) := flag i x / ∑ j, flag j x
def piece (t : ℝ) (i : ι) (x : ι → ℝ) := share i x * exp (-t*least x)
def mass (t : ℝ) (X : Sample → ι → ℝ) (i : ι) := ∫ w, piece t i (X w) ∂law

omit [Nonempty ι] in
lemma least_meas : Measurable (least (ι := ι)) := Measurable.iInf measurable_pi_apply

omit [Fintype ι] in
lemma least_nonneg {x : ι → ℝ} (h : ∀ i, 0 ≤ x i) : 0 ≤ least x := le_ciInf h

omit [Nonempty ι] in
lemma flag_meas (i : ι) : Measurable (flag i) :=
  Measurable.ite (measurableSet_eq_fun (measurable_pi_apply i) least_meas)
    measurable_const measurable_const

omit [Nonempty ι] in
lemma piece_meas (t : ℝ) (i : ι) : Measurable (piece t i) :=
  ((flag_meas i).div (Finset.measurable_sum _ fun j _ ↦ flag_meas j)).mul
    (measurable_const.mul least_meas).exp

omit [Fintype ι] [Nonempty ι] in
lemma flag_nonneg (i : ι) (x : ι → ℝ) : 0 ≤ flag i x := by
  unfold flag
  split <;> norm_num

omit [Nonempty ι] in
lemma share_nonneg (i : ι) (x : ι → ℝ) : 0 ≤ share i x :=
  div_nonneg (flag_nonneg _ _) (Finset.sum_nonneg fun _ _ ↦ flag_nonneg _ _)

lemma share_total (x : ι → ℝ) : ∑ i, share i x = 1 := by
  obtain ⟨i,hi⟩ := exists_eq_ciInf_of_finite (f := x)
  have hp : (0:ℝ) < ∑ j, flag j x := by
    refine Finset.sum_pos' (fun j _ ↦ flag_nonneg j _) ⟨i,Finset.mem_univ _,?_⟩
    rw [flag,if_pos (show x i = least x from hi)]
    norm_num
  simp only [share, ← Finset.sum_div, div_self hp.ne']

omit [Nonempty ι] in
lemma piece_nonneg (t : ℝ) (i : ι) (x : ι → ℝ) : 0 ≤ piece t i x :=
  mul_nonneg (share_nonneg _ _) (exp_pos _).le

lemma piece_total (t : ℝ) (x : ι → ℝ) : ∑ i, piece t i x = exp (-t*least x) := by
  simp only [piece, ← Finset.sum_mul, share_total, one_mul]


lemma share_le (i : ι) (x : ι → ℝ) : share i x ≤ 1 :=
  (Finset.single_le_sum (f := fun j ↦ share j x) (fun j _ ↦ share_nonneg j _) (Finset.mem_univ i)).trans
    (share_total _).le

lemma piece_le {t : ℝ} (ht : 0 ≤ t) (i : ι) (x : ι → ℝ) (hx : ∀ i, 0 ≤ x i) :
    piece t i x ≤ 1 :=
  mul_le_one₀ (share_le _ _) (exp_pos _).le
    (exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr ht) (least_nonneg hx)))

variable {X Y : Sample → ι → ℝ}

lemma piece_int {t : ℝ} (ht : 0 ≤ t) (mx : Measurable X) (hx : ∀ w i, 0 ≤ X w i) (i : ι) :
    Integrable (fun w ↦ piece t i (X w)) law := by
  refine Integrable.of_bound ((piece_meas t i).comp mx).aestronglyMeasurable 1 ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_nonneg (piece_nonneg _ _ _)]
  exact piece_le ht i _ (hx w)

omit [Nonempty ι] in
lemma mass_nonneg (t : ℝ) (X : Sample → ι → ℝ) (i : ι) : 0 ≤ mass t X i :=
  integral_nonneg (fun _ ↦ piece_nonneg _ _ _)

omit [Nonempty ι] in
lemma mass_eq (t : ℝ) (h : IdentDistrib X Y law law) (i : ι) :
    mass t X i = mass t Y i :=
  (h.comp (piece_meas t i)).integral_eq

lemma mass_total {t : ℝ} (ht : 0 ≤ t) (mx : Measurable X) (hx : ∀ w i, 0 ≤ X w i) :
    ∑ i, mass t X i = ∫ w, exp (-t*least (X w)) ∂law := by
  unfold mass
  rw [← integral_finsetSum _ (fun i _ ↦ piece_int ht mx hx i)]
  simp_rw [piece_total]


lemma mass_positive {t : ℝ} (ht : 0 ≤ t) (mx : Measurable X) (hx : ∀ w i, 0 ≤ X w i) :
    0 < ∑ i, mass t X i := by
  rw [mass_total ht mx hx]
  have hi : Integrable (fun w ↦ exp (-t*least (X w))) law := by
    simp_rw [← piece_total]
    exact integrable_finsetSum _ (fun i _ ↦ piece_int ht mx hx i)
  exact mgf_pos hi

/-- Only independence for each fixed continuation is required. -/
lemma factor_piece {t r : ℝ} (ht : 0 ≤ t) (mx : Measurable X) (hx : ∀ w i, 0 ≤ X w i)
    (F : ι → Sample → ℝ) (ind : ∀ i, IndepFun X (F i) law)
    (fi : ∀ i, Integrable (fun w ↦ exp (r*F i w)) law) :
    Integrable (fun w ↦ ∑ i, piece t i (X w)*exp (r*F i w)) law ∧
    (∫ w, ∑ i, piece t i (X w)*exp (r*F i w) ∂law) =
      ∑ i, mass t X i * ∫ w, exp (r*F i w) ∂law := by
  have split (i : ι) : IndepFun (fun w ↦ piece t i (X w)) (fun w ↦ exp (r*F i w)) law :=
    (ind i).comp (piece_meas t i) (show Measurable (fun x : ℝ ↦ exp (r*x)) by fun_prop)
  have terms (i : ι) (_ : i ∈ Finset.univ) :
      Integrable (fun w ↦ piece t i (X w)*exp (r*F i w)) law :=
    (split i).integrable_mul (piece_int ht mx hx i) (fi i)
  refine ⟨integrable_finsetSum _ terms,?_⟩
  rw [integral_finsetSum _ terms]
  apply Finset.sum_congr rfl
  intro i _
  exact (split i).integral_fun_mul_eq_mul_integral (piece_int ht mx hx i).aestronglyMeasurable
    (fi i).aestronglyMeasurable

lemma mix_lower {t : ℝ} (ht : 0 ≤ t) (x f : ι → ℝ) (v : ℝ)
    (ub : ∀ i, v ≤ x i + f i) :
    (∑ i, piece t i x * exp (-t * f i)) ≤ exp (-t*v) := by
  conv_rhs => rw [← one_mul (exp _),← share_total x,Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  rw [piece,mul_assoc,← exp_add,← mul_add]
  by_cases e : x i = least x
  · rw [← e]
    exact mul_le_mul_of_nonneg_left (exp_le_exp.mpr
      (mul_le_mul_of_nonpos_left (ub i) (neg_nonpos.mpr ht))) (share_nonneg _ _)
  · simp [share,flag,e]

lemma mix_upper {s : ℝ} (hs : 0 ≤ s) (t : ℝ) (x f : ι → ℝ) (v : ℝ)
    (ub : ∀ i, v ≤ x i + f i) :
    exp (s*v-(s+t)*least x) ≤ ∑ i, piece t i x * exp (s * f i) := by
  conv_lhs => rw [← one_mul (exp _),← share_total x,Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  rw [piece,mul_assoc,← exp_add]
  by_cases e : x i = least x
  · rw [← e]
    apply mul_le_mul_of_nonneg_left _ (share_nonneg _ _)
    apply exp_le_exp.mpr
    linarith only [mul_le_mul_of_nonneg_left (ub i) hs]
  · simp [share,flag,e]

#print axioms EdenT2.factor_piece
#print axioms EdenT2.mass_positive

end EdenT2
end

