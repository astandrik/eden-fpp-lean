import TiltPlan

/-! Exponentially weighted counting of the schedules. No infinite sum. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis
open EdenBoxes Real
open scoped Topology Classical
noncomputable section
namespace EdenTilt
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 14000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

variable {d R n k : ℕ} {s θ : ℝ}

def payment (R d : ℕ) (s : ℝ) := log (1+s)*EdenPlane.crossing (d*R+R) (d*R)

theorem stage_integrable (R d n k : ℕ) (hs : 0 < s) (θ : ℝ) :
    Integrable (fun w => ∑ f : Plan d n, weight R k θ f * charge R s f w) law :=
  integrable_finsetSum _ (fun f _ => (charge_integrable R hs f).const_mul _)

theorem stage (hs : 0 < s) (ht : 0 ≤ θ)
    (hz : Z R d θ ≤ exp (payment R d s))
    (hu : 4 * ((d:ℝ)+1) ≤ exp (payment R d s - θ * ↑(d*R)/2)) (n k : ℕ) :
    (∫ w, ∑ f : Plan d n, weight R k θ f * charge R s f w ∂law) ≤
      exp (-θ * threshold (d*R) k) := by
  have i (f : Plan d n) (_ : f ∈ Finset.univ) :
      Integrable (fun w => weight R k θ f * charge R s f w) law :=
    (charge_integrable R hs f).const_mul _
  rw [integral_finsetSum _ i]
  have cap : (∑ f : Plan d n, ∫ w, weight R k θ f * charge R s f w ∂law) ≤
      (∑ f : Plan d n, weight R k θ f) * exp (-(n:ℝ) * payment R d s) := by
    rw [Finset.sum_mul]
    apply Finset.sum_le_sum
    intro f _
    rw [integral_const_mul]
    apply mul_le_mul_of_nonneg_left _ (weight_pos ..).le
    refine (charge_bound R hs f).trans_eq ?_
    unfold payment
    congr 1
    ring
  refine cap.trans ?_
  by_cases he : n=2*k
  · subst n
    simp only [weight,if_true,Finset.sum_const,Finset.card_univ,plan_count,nsmul_eq_mul,mul_one]
    push_cast
    refine (mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by positivity) hu (2*k)) (exp_pos _).le).trans ?_
    rw [← exp_nat_mul,← exp_add,exp_le_exp]
    unfold threshold
    push_cast
    nlinarith only [show 0 ≤ θ * ((d:ℝ)*R) by positivity]
  · have eq : (∑ f : Plan d n, weight R k θ f) =
        Z R d θ ^ n * exp (-θ * threshold (d*R) k) := by
      rw [← factor,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro f _
      rw [weight,if_neg he,← exp_add]
      congr 1
      ring
    rw [eq]
    have hn : 0 ≤ Z R d θ := Finset.sum_nonneg fun _ _ => (exp_pos _).le
    refine (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hn hz n) (exp_pos _).le)
      (exp_pos _).le).trans_eq ?_
    rw [← exp_nat_mul,← exp_add,← exp_add]
    congr 1
    ring

theorem finite (len : 0 < d*R) (hs : 0 < s) (ht : 0 ≤ θ)
    (hz : Z R d θ ≤ exp (payment R d s))
    (hu : 4 * ((d:ℝ)+1) ≤ exp (payment R d s - θ * ↑(d*R)/2)) (k : ℕ) :
    exp (-s * (∫ w, point (k*(d*R)) w ∂law) + θ * threshold (d*R) k) ≤ 2*k+1 := by
  have it := point_integrable (k*(d*R))
  have ie := (EdenGammaPaths.point_moments (k*(d*R))).exp_integrable (by linarith : -s < 1)
  have cmp := convexOn_exp.map_integral_le continuous_exp.continuousOn isClosed_univ
      (Eventually.of_forall fun _ ↦ Set.mem_univ _) (it.const_mul (-s)) ie
  rw [integral_const_mul] at cmp
  have i (n : ℕ) (_ : n ∈ Finset.range (2*k+1)) :=
    stage_integrable R d n k hs θ
  have low : exp (-s * (∫ w, point (k*(d*R)) w ∂law)) ≤
      (2*(k:ℝ)+1) * exp (-θ * threshold (d*R) k) := by
    refine cmp.trans ?_
    refine (integral_mono ie (integrable_finsetSum _ i) (pass_point len hs ht)).trans ?_
    rw [integral_finsetSum _ i]
    refine (Finset.sum_le_card_nsmul _ _ _ (fun n _ => stage hs ht hz hu n k)).trans ?_
    rw [Finset.card_range,nsmul_eq_mul]
    push_cast
    exact le_rfl
  rw [exp_add]
  refine (mul_le_mul_of_nonneg_right low (exp_pos _).le).trans_eq ?_
  rw [mul_assoc,← exp_add,neg_mul,neg_add_cancel,exp_zero,mul_one]

theorem dominates {z x : ℝ} (hz : 0 < z) (hx : 0 < x) (h : 8 < z^2*x) :
    2*x+1 < exp (z*x) := by
  have p := mul_self_le_mul_self (by positivity) (add_one_le_exp (z*x/2))
  rw [← exp_add,show z*x/2 + z*x/2 = z*x by ring] at p
  nlinarith only [p,mul_lt_mul_of_pos_right h hx,show 0 < z*x by positivity]

theorem axial (len : 0 < d*R) (hs : 0 < s) (ht : 0 ≤ θ)
    (hz : Z R d θ ≤ exp (payment R d s))
    (hu : 4 * ((d:ℝ)+1) ≤ exp (payment R d s - θ * ↑(d*R)/2)) :
    θ/s ≤ mu := by
  by_contra! bad
  let L := d*R
  have hL : 1 ≤ (L:ℝ) := by exact_mod_cast len
  have h0 : 0 < (L:ℝ) := lt_of_lt_of_le zero_lt_one hL
  let z := (θ - s*mu)/4
  have z0 : 0 < z := by
    unfold z
    have b := (lt_div_iff₀ hs).mp bad
    linarith only [b]
  have hk : Tendsto (fun k : ℕ => k*L) atTop atTop :=
    tendsto_atTop_mono (fun k => Nat.le_mul_of_pos_right k len) tendsto_id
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
  exact (not_lt.mpr ((exp_le_exp.mpr gain).trans (finite len hs ht hz hu k)))
    (dominates z0 kp (by linarith only [d1]))

end EdenTilt
#check EdenTilt.axial
#print axioms EdenTilt.finite
#print axioms EdenTilt.axial
