import BandCharge

/-! Integral bounds for the first target line and for a distant point. Jensen and the exact mean limit then bound the mean at twice the band spacing. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

variable {L g J : ℕ} {s B m : ℝ}
theorem point_exp (hg : 0<g) (hs : 0<s) (hb : B ≤ avg (2*L)/2) (hm : m ≤ mu)
    (hj : B ≤ m*g*J) (h : 1/3 ≤ log (1+s) * (m*g)) (k : ℕ) :
    (∫ w, exp (-s*point (k*L) w) ∂law) ≤ (common B s g*(2*J+7))^k := by
  have it := (point_moments (k*L)).exp_integrable (by linarith : -s < 1)
  refine domination (ι:=Moves k) it (fun _ ↦ (exp_pos _).le) (ticket_int (g:=g) (L:=L) hs)
    (fun _ _ ↦ ticket_pos _ _) ?_ (by unfold common;positivity) (budget hs (fun f _ ↦ estimated f hb hm hj) h)
  exact fun w z cap ↦ any_point hg hs w z cap _ (by rw [axis_scale])

theorem line_exp (hg : 0<g) (hs : 0<s)
    (due : ∀ f : Moves 1, Nonempty (Attempt L g f) →
      (∑ i, amount g J B m (f i)) ≤ ∫ w, value L g f w ∂law)
    (h : 1/3 ≤ log (1+s) * (m*g)) :
    (∫ w, exp (-s*line L w) ∂law) ≤ (2*J+7) * exp (-log (1+s)*(B-priceRope (g-1))) := by
  have it := (line_moments L).exp_integrable (by linarith : -s < 1)
  rw [mul_comm,← pow_one (exp _ * _)]
  refine domination (ι:=Moves 1) it (fun _ ↦ (exp_pos _).le) (ticket_int (g:=g) (L:=L) hs)
    (fun _ _ ↦ ticket_pos _ _) ?_ (by positivity) (budget hs due h)
  intro w c cap
  have showy (y : ℤ) : exp (-s*passageTime (weights w) 0 (L,y)) ≤ c :=
    any_point hg hs w c cap _ (by simp)
  have pos := (exp_pos _).trans_le (showy 0)
  apply (le_log_iff_exp_le pos).mp
  have bound : -log c/s ≤ line L w := by
    apply le_ciInf
    intro y
    have cmp := (le_log_iff_exp_le pos).mpr (showy y)
    rw [div_le_iff₀ hs]
    linarith
  rw [div_le_iff₀ hs] at bound
  linarith

theorem comparison (hg : 0<g) (hs : 0<s) (hb : B ≤ avg (2*L)/2) (hm : m ≤ mu)
    (hj : B ≤ m*g*J) (h : 1/3 ≤ log (1+s) * (m*g)) (k : ℕ) :
    -s*avg (k*L) ≤ k * (log (2*J+7) - log (1+s)*(B-priceRope (g-1))) := by
  have it := point_integrable (k*L)
  have ie := (point_moments (k*L)).exp_integrable (by linarith : -s < 1)
  have cmp := convexOn_exp.map_integral_le continuous_exp.continuousOn isClosed_univ
      (Eventually.of_forall fun _ ↦ Set.mem_univ _) (it.const_mul (-s)) ie
  rw [integral_const_mul] at cmp
  apply exp_le_exp.mp
  refine (cmp.trans (point_exp hg hs hb hm hj h k)).trans_eq ?_
  rw [exp_nat_mul,sub_eq_add_neg,exp_add,exp_log (by positivity),common,mul_comm,neg_mul]

theorem price (hl : 0 < L) (hg : 0<g) (hs : 0<s) (hb : B ≤ avg (2*L)/2) (hm : m ≤ mu)
    (hj : B ≤ m*g*J) (h : 1/3 ≤ log (1+s) * (m*g)) :
    log (1+s)*(B-priceRope (g-1)) ≤ s*L*mu + log (2*J+7) := by
  have t : Tendsto (fun k : ℕ ↦ k*L) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ Nat.le_mul_of_pos_right k hl) tendsto_id
  have limit : (log (1+s)*(B-priceRope (g-1))-log (2*J+7))/(s*L) ≤ mu := by
    refine ge_of_tendsto (limit_means.comp t) ?_
    filter_upwards [eventually_gt_atTop (0:ℕ)] with k hk
    change _ ≤ avg (k*L)/((k*L:ℕ):ℝ)
    rw [div_le_div_iff₀ (by positivity) (by positivity),Nat.cast_mul]
    linarith only [mul_le_mul_of_nonneg_right (comparison hg hs hb hm hj h k)
      (Nat.cast_nonneg (α:=ℝ) L)]
  rw [div_le_iff₀ (by positivity)] at limit
  linarith only [limit]

end EdenBands
#print axioms EdenBands.point_exp
#print axioms EdenBands.line_exp
#print axioms EdenBands.comparison
#print axioms EdenBands.price
