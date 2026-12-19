import AnisoRoute
import TiltBound

/-! Sum the weighted schedules. Unlike the isotropic variant, the cost lower
bound is not constant along a schedule. The factorization uses its sum. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis Real
open scoped Topology Classical
noncomputable section
namespace EdenSkew
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 14000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

variable {g : Grid} {s θ : ℝ}

def tariff (g : Grid) (s θ : ℝ) (m : Mark) :=
  exp (θ * ((g.move m).1:ℝ) - log (1+s) * g.stage m)
def total (g : Grid) (s θ : ℝ) := ∑ m : Mark, tariff g s θ m

theorem factor (g : Grid) (s θ : ℝ) (n : ℕ) :
    (∑ f : Plan n, exp (θ * (progress g n f : ℝ) - log (1+s) * expected g n f)) =
      (total g s θ)^n := by
  induction n with
  | zero => simp [progress,expected]
  | succ n ih =>
    let e := Fin.consEquiv (n := n) (fun _ => Mark)
    rw [← e.sum_comp (fun f => exp (θ * (progress g (n+1) f : ℝ) - log (1+s) * expected g (n+1) f)),
        Fintype.sum_prod_type]
    change (∑ v : Mark, ∑ f : Plan n,
      exp (θ * (progress g (n+1) (Fin.cons v f) : ℝ) - log (1+s) * expected g (n+1) (Fin.cons v f))) = _
    have sep (v : Mark) (f : Plan n) :
        exp (θ * (progress g (n+1) (Fin.cons v f) : ℝ) - log (1+s) * expected g (n+1) (Fin.cons v f)) =
        tariff g s θ v * exp (θ * ↑(progress g n f) - log (1+s) * expected g n f) := by
      unfold tariff
      rw [← exp_add]
      simp only [progress,expected,Fin.cons_zero,Fin.cons_succ,Int.cast_add]
      congr 1
      ring
    simp only [sep,← Finset.mul_sum,ih,← Finset.sum_mul]
    rw [pow_succ']
    rfl

theorem nonneg (g : Grid) (s θ : ℝ) : 0 ≤ total g s θ :=
  Finset.sum_nonneg fun _ _ => (exp_pos _).le

theorem stage_integrable (g : Grid) (n k : ℕ) (hs : 0 < s) (θ : ℝ) :
    Integrable (fun w => ∑ f : Plan n, weight g k θ f * charge g s f w) law :=
  integrable_finsetSum _ (fun f _ => (charge_integrable g hs f).const_mul _)

theorem stage (hs : 0 < s) (ht : 0 ≤ θ)
    (hz : total g s θ ≤ 1) (hu : total g s 0 ≤ exp (-θ * g.L/2)) (n k : ℕ) :
    (∫ w, ∑ f : Plan n, weight g k θ f * charge g s f w ∂law) ≤
      exp (-θ * threshold g.L k) := by
  have i (f : Plan n) (_ : f ∈ Finset.univ) :
      Integrable (fun w => weight g k θ f * charge g s f w) law :=
    (charge_integrable g hs f).const_mul _
  rw [integral_finsetSum _ i]
  have cap : (∑ f : Plan n, ∫ w, weight g k θ f * charge g s f w ∂law) ≤
      ∑ f : Plan n, weight g k θ f * exp (-log (1+s) * expected g n f) := by
    apply Finset.sum_le_sum
    intro f _
    rw [integral_const_mul]
    exact mul_le_mul_of_nonneg_left (charge_bound g hs f) (weight_pos ..).le
  refine cap.trans ?_
  by_cases he : n=2*k
  · subst n
    have t := factor g s 0 (2*k)
    simp only [zero_mul,zero_sub,← neg_mul] at t
    simp only [weight,if_true,one_mul]
    rw [t]
    refine (pow_le_pow_left₀ (nonneg g s 0) hu (2*k)).trans ?_
    rw [← exp_nat_mul,exp_le_exp]
    unfold threshold
    push_cast
    nlinarith only [show 0 ≤ θ * (g.L:ℝ) by positivity]
  · have eq : (∑ f : Plan n, weight g k θ f * exp (-log (1+s) * expected g n f)) =
        total g s θ ^ n * exp (-θ * threshold g.L k) := by
      rw [← factor,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro f _
      rw [weight,if_neg he,← exp_add,← exp_add]
      congr 1
      ring
    rw [eq]
    refine le_trans (mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (nonneg g s θ) hz n) (exp_pos _).le) ?_
    simp

theorem finite (hs : 0 < s) (ht : 0 ≤ θ)
    (hz : total g s θ ≤ 1)
    (hu : total g s 0 ≤ exp (-θ * g.L/2)) (k : ℕ) :
    exp (-s * (∫ w, point (k*g.L) w ∂law) + θ * threshold g.L k) ≤ 2*k+1 := by
  have it := point_integrable (k*g.L)
  have ie := (EdenGammaPaths.point_moments (k*g.L)).exp_integrable (by linarith : -s < 1)
  have cmp := convexOn_exp.map_integral_le continuous_exp.continuousOn isClosed_univ
      (Eventually.of_forall fun _ ↦ Set.mem_univ _) (it.const_mul (-s)) ie
  rw [integral_const_mul] at cmp
  have i (n : ℕ) (_ : n ∈ Finset.range (2*k+1)) :=
    stage_integrable g n k hs θ
  have low : exp (-s * (∫ w, point (k*g.L) w ∂law)) ≤
      (2*(k:ℝ)+1) * exp (-θ * threshold g.L k) := by
    refine cmp.trans ?_
    refine (integral_mono ie (integrable_finsetSum _ i) (pass_point g hs ht)).trans ?_
    rw [integral_finsetSum _ i]
    refine (Finset.sum_le_card_nsmul _ _ _ (fun n _ => stage hs ht hz hu n k)).trans ?_
    rw [Finset.card_range,nsmul_eq_mul]
    push_cast
    exact le_rfl
  rw [exp_add]
  refine (mul_le_mul_of_nonneg_right low (exp_pos _).le).trans_eq ?_
  rw [mul_assoc,← exp_add,neg_mul,neg_add_cancel,exp_zero,mul_one]

theorem axial (hs : 0 < s) (ht : 0 ≤ θ)
    (hz : total g s θ ≤ 1)
    (hu : total g s 0 ≤ exp (-θ * g.L/2)) :
    θ/s ≤ mu := by
  by_contra! bad
  let L := g.L
  have hL : 1 ≤ (L:ℝ) := by exact_mod_cast g.positive
  have h0 : 0 < (L:ℝ) := lt_of_lt_of_le zero_lt_one hL
  let z := (θ - s*mu)/4
  have z0 : 0 < z := by
    unfold z
    have b := (lt_div_iff₀ hs).mp bad
    linarith only [b]
  have hk : Tendsto (fun k : ℕ => k*L) atTop atTop :=
    tendsto_atTop_mono (fun k => Nat.le_mul_of_pos_right k g.positive) tendsto_id
  have lim : Tendsto (fun k : ℕ => (∫ w, point (k*L) w ∂law) / ↑(k*L)) atTop (𝓝 mu) :=
    EdenRect.limit_means.comp hk
  have near := lim.eventually (gt_mem_nhds (show mu < (θ-2*z)/s by
    rw [lt_div_iff₀ hs]
    unfold z
    linarith only [(lt_div_iff₀ hs).mp bad]))
  obtain ⟨k,hk,large,larger,hpos⟩ := (near.and
    (((tendsto_natCast_atTop_atTop (R := ℝ)).eventually (eventually_gt_atTop (8/z^2))).and
    (((tendsto_natCast_atTop_atTop (R := ℝ)).eventually (eventually_gt_atTop (θ/z))).and
      (eventually_gt_atTop (0:ℕ))))).exists
  have kp : 0 < (k:ℝ) := by exact_mod_cast hpos
  have d1 := (div_lt_iff₀ (by positivity : 0 < z^2)).mp large
  have d2 := (div_lt_iff₀ z0).mp larger
  have gain : z*(k:ℝ) ≤ -s * (∫ w, point (k*L) w ∂law) + θ * threshold L k := by
    have hlen : 0 < ((k*L:ℕ):ℝ) := by rw [Nat.cast_mul]; positivity
    change (∫ w, point (k*L) w ∂law) / ↑(k*L) < (θ-2*z)/s at hk
    rw [div_lt_div_iff₀ hlen hs,Nat.cast_mul] at hk
    unfold threshold
    have comp := mul_le_mul_of_nonneg_left hL (show 0 ≤ z * (k:ℝ) by positivity)
    linarith only [hk,mul_lt_mul_of_pos_right d2 h0,comp]
  exact (not_lt.mpr ((exp_le_exp.mpr gain).trans (finite hs ht hz hu k)))
    (EdenTilt.dominates z0 kp (by linarith only [d1]))

end EdenSkew
#check EdenSkew.axial
#print axioms EdenSkew.factor
#print axioms EdenSkew.finite
#print axioms EdenSkew.axial
