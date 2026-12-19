import EdenBoxes

/-! The option, exponential-moment and Jensen arguments follow RectRoute,
RectCharge and RectBound of v5. A plan is coarse. Its admissibility for an
option is required for all weight fields before taking any infimum. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBoxes
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

variable {R d k : ℕ}

def start (R : ℕ) : Vertex := (-(R:ℤ),0)

abbrev OptionFor (R : ℕ) (f : Plan d k) :=
  {ds : List Step // (∀ w, score R d (start R) k f w ≤ pathCost (weights w) 0 ds) ∧
    (bonds 0 ds).Nodup}

def supportFor (R : ℕ) (f : Plan d k) (b : OptionFor R f) :=
  (bonds 0 b.val).toFinset

def cheapest (R : ℕ) (f : Plan d k) : Sample → ℝ :=
  F (supportFor R f) (fun _ => 0)

theorem option_cost {f : Plan d k} (a : OptionFor R f) (w : Sample) :
    (∑ e ∈ supportFor R f a, max 0 (w e)) + (0:ℝ) = pathCost (weights w) 0 a.val := by
  rw [pathCost_finset a.property.2,add_zero]
  rfl

theorem option_upper {f : Plan d k} (a : OptionFor R f) (w : Sample) :
    cheapest R f w ≤ pathCost (weights w) 0 a.val := by
  rw [← option_cost a w]
  apply ciInf_le
  refine ⟨0,?_⟩
  rintro _ ⟨b,rfl⟩
  exact (pathCost_nonneg (fun _ => le_max_left 0 _) 0 b.val).trans_eq (option_cost b w).symm

theorem option_moments (R : ℕ) (f : Plan d k) [Nonempty (OptionFor R f)] :
    Moments (cheapest R f) := F_moments _ _ fun _ => le_rfl

theorem option_lower (R : ℕ) (f : Plan d k) [Nonempty (OptionFor R f)] :
    (k : ℝ) * EdenPlane.crossing (d*R+R) (d*R) ≤ ∫ w, cheapest R f w ∂law := by
  obtain ⟨hi,hk⟩ := score_mean R d k (start R) f
  rw [← hk]
  apply integral_mono hi (option_moments R f).integrable
  intro w
  change score R d (start R) k f w ≤ cheapest R f w
  unfold cheapest F
  apply le_ciInf
  intro b
  exact (b.property.1 w).trans_eq (option_cost b w).symm

open Real
open scoped Classical

def charge (R : ℕ) (s : ℝ) (f : Plan d k) (w : Sample) : ℝ :=
  if Nonempty (OptionFor R f) then exp (-s * cheapest R f w) else 0

theorem charge_nonneg (R : ℕ) (s : ℝ) (f : Plan d k) (w : Sample) :
    0 ≤ charge R s f w := by
  unfold charge
  split
  · exact (exp_pos _).le
  · exact le_rfl

theorem charge_integrable (R : ℕ) {s : ℝ} (hs : 0 < s) (f : Plan d k) :
    Integrable (charge R s f) law := by
  unfold charge
  by_cases h : Nonempty (OptionFor R f)
  · simp only [if_pos h]
    exact (option_moments R f).exp_integrable (by linarith)
  · simp only [if_neg h]
    exact integrable_const _

theorem charge_bound (R : ℕ) {s : ℝ} (hs : 0 < s) (f : Plan d k) :
    (∫ w, charge R s f w ∂law) ≤
    exp (-log (1+s) * (k * EdenPlane.crossing (d*R+R) (d*R))) := by
  by_cases h : Nonempty (OptionFor R f)
  · simp only [charge, if_pos h]
    have e := (option_moments R f).log_moment (by linarith : -s < 1)
    rw [sub_neg_eq_add] at e
    have m := mul_le_mul_of_nonpos_left (option_lower R f)
      (neg_nonpos.mpr (log_nonneg (show 1 ≤ 1+s by linarith)))
    by_cases q : 0 < ∫ w, exp (-s * cheapest R f w) ∂law
    · exact (log_le_iff_le_exp q).mp (e.trans m)
    · exact (le_of_not_gt q).trans (exp_pos _).le
  · simp only [charge, if_neg h,integral_zero]
    exact (exp_pos _).le

theorem union_cost (len : 0 < d*R) {s : ℝ} (hs : 0 < s) (w : Sample)
    (ds : List Step) (hx : (0 : Vertex) + displacement ds = (k*(d*R)) • axis) :
    exp (-s * pathCost (weights w) 0 ds) ≤ ∑ f : Plan d k, charge R s f w := by
  have ha : Allowed Set.univ 0 ((k*(d*R)) • axis) ds :=
    ⟨hx,fun _ _ => Set.mem_univ _⟩
  obtain ⟨es,he,hn,_,hc⟩ := simplify_route ha
  have far' : EdenRect.Away (k*(d*R)+R) (start R) (0+displacement es) := by
    rw [he.1,axis_scale]
    exact Or.inr (Or.inl (by simp only [start]; omega))
  have here : EdenRect.Inside R (start R) 0 := by
    simp only [EdenRect.Inside,start,Prod.fst_zero,Prod.snd_zero]
    omega
  obtain ⟨f,hf⟩ := plan_exists len k (start R) 0 es here far'
  let a : OptionFor R f := ⟨es,hf,hn⟩
  have fee : cheapest R f w ≤ pathCost (weights w) 0 ds :=
    (option_upper a w).trans (hc _ (fun _ => le_max_left _ _))
  refine le_trans ?_ (Finset.single_le_sum (f := fun i => charge R s i w)
     (fun i _ => charge_nonneg R s i w) (Finset.mem_univ f))
  rw [charge, if_pos (show Nonempty (OptionFor R f) from ⟨a⟩)]
  exact exp_le_exp.mpr (mul_le_mul_of_nonpos_left fee (by linarith))

theorem union_point (len : 0 < d*R) {s : ℝ} (hs : 0 < s) (w : Sample) :
    exp (-s * point (k*(d*R)) w) ≤ ∑ f : Plan d k, charge R s f w := by
  obtain ⟨ds,hd⟩ := exists_path 0 ((k*(d*R)) • axis)
  have pos := (exp_pos _).trans_le (union_cost (k := k) len hs w ds hd)
  apply (le_log_iff_exp_le pos).mp
  have key : -log (∑ f : Plan d k, charge R s f w) / s ≤ point (k*(d*R)) w := by
    unfold point passageTime
    apply le_csInf (path_costs_nonempty _ _ _)
    rintro _ ⟨p,hp,rfl⟩
    have low := (le_log_iff_exp_le pos).mpr (union_cost (k := k) len hs w p hp)
    rw [div_le_iff₀ hs]
    linarith
  rw [div_le_iff₀ hs] at key
  linarith

theorem payment (len : 0 < d*R) {s : ℝ} (hs : 0 < s) (k : ℕ) :
    -s * (∫ w, point (k*(d*R)) w ∂law) ≤
    k * log (4*(d+1)) + -log (1+s) * (k * EdenPlane.crossing (d*R+R) (d*R)) := by
  have it := point_integrable (k*(d*R))
  have ie := (point_moments (k*(d*R))).exp_integrable (by linarith : -s < 1)
  have cmp := convexOn_exp.map_integral_le continuous_exp.continuousOn isClosed_univ
      (Eventually.of_forall fun _ ↦ Set.mem_univ _) (it.const_mul (-s)) ie
  rw [integral_const_mul] at cmp
  have ig (f : Plan d k) (_ : f ∈ Finset.univ) : Integrable (charge R s f) law :=
    charge_integrable R hs f
  apply exp_le_exp.mp
  refine cmp.trans ?_
  refine (integral_mono ie (integrable_finsetSum Finset.univ ig) (union_point len hs)).trans ?_
  rw [integral_finsetSum _ ig, exp_add,exp_nat_mul,exp_log (by positivity : 0 < 4*((d:ℝ)+1))]
  refine (Finset.sum_le_card_nsmul _ _ _ (fun f _ => charge_bound R hs f)).trans ?_
  rw [Finset.card_univ,plan_count,nsmul_eq_mul]
  push_cast
  exact le_rfl

theorem ratio (len : 0 < d*R) {s : ℝ} (hs : 0 < s) {k : ℕ} (hk : 0 < k) :
    (log (1+s) * EdenPlane.crossing (d*R+R) (d*R) - log (4*(d+1))) / (s * ↑(d*R)) ≤
    (∫ w, point (k*(d*R)) w ∂law) / ↑(k*(d*R)) := by
  rw [div_le_div_iff₀ (by positivity) (by positivity),Nat.cast_mul]
  have p := mul_le_mul_of_nonneg_right (payment len hs k) (Nat.cast_nonneg (α := ℝ) (d*R))
  linarith

theorem coarse (len : 0 < d*R) {s : ℝ} (hs : 0 < s) :
    (log (1+s) * EdenPlane.crossing (d*R+R) (d*R) - log (4*(d+1))) / (s * ↑(d*R)) ≤ mu := by
  have h : Tendsto (fun k : ℕ => k*(d*R)) atTop atTop :=
    tendsto_atTop_mono (fun k => Nat.le_mul_of_pos_right k len) tendsto_id
  refine ge_of_tendsto (EdenRect.limit_means.comp h) ?_
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with k hk
  exact ratio len hs hk

end EdenBoxes
#check EdenBoxes.coarse
#print axioms EdenBoxes.coarse
