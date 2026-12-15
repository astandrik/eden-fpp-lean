import MinWeights

/-! Continuation from one deterministic entry. Its negative moment controls its
positive moment. Independence is used only across disjoint sets of edges. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192


variable {ι : Type} [Fintype ι] [Nonempty ι]
variable {X Y : Sample → ι → ℝ} {F : ι → Sample → ℝ} {V : Sample → ℝ}
variable {s t : ℝ}

lemma jensen_neg {v : ℝ} (ht : 0 ≤ t) (hi : Integrable V law)
    (he : Integrable (fun w ↦ exp (-t*V w)) law)
    (hav : (∫ w, V w ∂law) ≤ v) :
    exp (-t*v) ≤ ∫ w, exp (-t*V w) ∂law := by
  have cmp := convexOn_exp.map_integral_le continuous_exp.continuousOn isClosed_univ
    (Eventually.of_forall fun _ ↦ mem_univ _) (hi.const_mul (-t)) he
  rw [integral_const_mul] at cmp
  exact (exp_le_exp.mpr (mul_le_mul_of_nonpos_left hav (neg_nonpos.mpr ht))).trans cmp

lemma select_negative (ht : 0 ≤ t) (mx : Measurable X) (hx : ∀ w i, 0 ≤ X w i)
    (ind : ∀ i, IndepFun X (F i) law) (fi : ∀ i, Integrable (fun w ↦ exp (-t*F i w)) law)
    (vi : Integrable (fun w ↦ exp (-t*V w)) law) (ub : ∀ i w, V w ≤ X w i + F i w) :
    (∑ i, mass t X i * ∫ w, exp (-t*F i w) ∂law) ≤ ∫ w, exp (-t*V w) ∂law := by
  obtain ⟨int,eq⟩ := factor_piece ht mx hx F ind fi
  rw [← eq]
  exact integral_mono int vi fun w ↦ mix_lower ht (X w) (fun i ↦ F i w) _ (fun i ↦ ub i w)

lemma select_positive (hs : 0 ≤ s) (ht : 0 ≤ t) (mx : Measurable X) (hx : ∀ w i, 0 ≤ X w i)
    (ind : ∀ i, IndepFun X (F i) law) (fi : ∀ i, Integrable (fun w ↦ exp (s*F i w)) law)
    (ub : ∀ i w, V w ≤ X w i + F i w) :
    (∫ w, exp (s*V w-(s+t)*least (X w)) ∂law) ≤ ∑ i, mass t X i * ∫ w, exp (s*F i w) ∂law := by
  obtain ⟨int,eq⟩ := factor_piece ht mx hx F ind fi
  rw [← eq]
  refine integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ (exp_pos _).le) int ?_
  filter_upwards with w
  exact mix_upper hs t (X w) (fun i ↦ F i w) _ (fun i ↦ ub i w)


structure Bridge (H : ℕ) (X Y : Sample → I H → ℝ) (V : Sample → ℝ)
    (F : I H → Sample → ℝ) (C : I H → I H → Sample → ℝ) (D b : ℝ) : Prop where
  mx : Measurable X
  my : Measurable Y
  nx : ∀ w i, 0 ≤ X w i
  ny : ∀ w i, 0 ≤ Y w i
  same : IdentDistrib X Y law law
  left : ∀ i, IndepFun X (F i) law
  right : ∀ i j, IndepFun Y (C i j) law
  first : ∀ i w, V w ≤ X w i + F i w
  second : ∀ i j w, F i w ≤ C i j w + Y w j
  whole : Moments V
  extra : ∀ i, Moments (F i)
  short : ∀ i j, Moments (C i j)
  avg : ∀ i j, (∫ w, C i j w ∂law) ≤ D + b * dist i j
  slope : 0 ≤ b

namespace Bridge
variable {H : ℕ} {L R : Sample → I H → ℝ} {T : Sample → ℝ}
  {B : I H → Sample → ℝ} {C : I H → I H → Sample → ℝ} {D b : ℝ}
  (h : Bridge H L R T B C D b)

include h

theorem continuation (ht : 0 ≤ t) (i : I H) :
    exp (-t*D) * (∑ j, exp (-(t*b)*dist i j) * mass t L j) ≤
      ∫ w, exp (-t * B i w) ∂law := by
  have hn : -t < 1 := by linarith
  have k := select_negative (V := B i) ht h.my h.ny (h.right i)
    (fun j ↦ (h.short i j).exp_integrable hn) ((h.extra i).exp_integrable hn)
    (fun j w ↦ (h.second i j w).trans (add_comm _ _).le)
  refine le_trans ?_ k
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j _
  rw [← mass_eq t h.same j]
  have z := jensen_neg ht (h.short i j).integrable ((h.short i j).exp_integrable hn)
    (h.avg i j)
  refine le_trans ?_ (mul_le_mul_of_nonneg_left z (mass_nonneg _ _ _))
  rw [show -t*(D+b*dist i j) = -t*D + -(t*b)*dist i j by ring,exp_add]
  exact le_of_eq (by ring)

theorem negative (ht : 0 ≤ t) :
    exp (-t*D) * ((∫ w, exp (-t*least (L w)) ∂law)^2 / (1 + H*(t*b))) ≤
      ∫ w, exp (-t*T w) ∂law := by
  have hn : -t < 1 := by linarith
  have k := select_negative ht h.mx h.nx h.left
    (fun j ↦ (h.extra j).exp_integrable hn) (h.whole.exp_integrable hn) h.first
  rw [← mass_total ht h.mx h.nx]
  refine le_trans ?_ k
  refine (mul_le_mul_of_nonneg_left (kernel_mean (mul_nonneg ht h.slope) _) (exp_pos _).le).trans ?_
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (h.continuation ht i) (mass_nonneg _ _ _))
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  exact le_of_eq (Finset.sum_congr rfl fun j _ ↦ by ring)


theorem positive (hs : 0 ≤ s) (h1 : s < 1) (link : t = s/(1-s)) :
    (∫ w, exp (s*T w-(s+t)*least (L w)) ∂law) ≤ exp (t*D)*(1 + H*(t*b)) := by
  have ht : 0 ≤ t := by rw [link]; exact div_nonneg hs (sub_nonneg.mpr h1.le)
  let p := mass t L
  let k := fun i ↦ ∑ j, exp (-(t*b)*dist i j) * p j
  have nonneg : ∀ i, 0 ≤ p i := mass_nonneg _ _
  have kp (i : I H) : 0 < k i := by
    have sm : 0 < ∑ j, p j := mass_positive ht h.mx h.nx
    have any : ∃ j, 0 < p j := by
      by_contra! hno
      exact sm.not_ge (Finset.sum_nonpos (fun j _ ↦ hno j))
    obtain ⟨j,hpos⟩ := any
    exact Finset.sum_pos' (fun j _ ↦ mul_nonneg (exp_pos _).le (nonneg j))
      ⟨j,Finset.mem_univ _,mul_pos (exp_pos _) hpos⟩
  have price (i : I H) : (∫ w, exp (s*B i w) ∂law) * k i ≤ exp (t*D) := by
    have paid : (∫ w, exp (s*B i w) ∂law) *
        (∫ w, exp (-t*B i w) ∂law) ≤ 1 := by
      rw [link]
      exact (h.extra i).moment_pair h1
    have hi : 0 ≤ ∫ w, exp (s*B i w) ∂law := integral_nonneg (fun _ ↦ (exp_pos _).le)
    have r := (mul_le_mul_of_nonneg_left (h.continuation ht i) hi).trans paid
    change _ * (exp (-t*D)*k i) ≤ 1 at r
    rw [neg_mul,exp_neg,mul_left_comm,inv_mul_le_iff₀ (exp_pos _),mul_one] at r
    exact r
  refine (select_positive hs ht h.mx h.nx h.left
    (fun j ↦ (h.extra j).exp_integrable h1) h.first).trans ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_left
    (kernel_ratio (mul_nonneg ht h.slope) p nonneg kp) (exp_pos _).le)
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have le := (le_div_iff₀ (kp i)).mpr (price i)
  exact (mul_le_mul_of_nonneg_left le (nonneg i)).trans (le_of_eq (by unfold k p; ring))

end Bridge
#print axioms EdenT2.Bridge.negative
#print axioms EdenT2.Bridge.positive

end EdenT2
end

