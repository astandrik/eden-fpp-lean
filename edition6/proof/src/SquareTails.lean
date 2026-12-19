import RectBound

/-! One square controls the entire target line. This argument does not use a
union bound over the infinitely many endpoints on the line. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open EdenRect Real
open scoped Topology Classical
noncomputable section
namespace EdenV4
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192

local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

theorem first_exit {n : ℕ} (hn : 0 < n) {s : ℝ} (hs : 0 < s) (w : Sample)
    (j : ℤ) (ds : List Step) (hx : (0 : Vertex) + displacement ds = ((n:ℤ),j)) :
    exp (-s * pathCost (weights w) 0 ds) ≤ ∑ f : Schedule n 1, charge s f w := by
  have ha : Allowed Set.univ 0 ((n:ℤ),j) ds := ⟨hx, fun _ _ => Set.mem_univ _⟩
  obtain ⟨es,he,hnodup,_,hc⟩ := simplify_route ha
  have far' : Away (1*n) 0 (0+displacement es) := by
    rw [he.1,one_mul]
    exact Or.inr (Or.inl (by simp))
  obtain ⟨f,hf⟩ := schedule_exists hn 1 0 es far'
  let a : OptionFor f := ⟨es,hf,hnodup⟩
  have fee : cheapest f w ≤ pathCost (weights w) 0 ds :=
    (option_upper a w).trans (hc _ (fun _ => le_max_left _ _))
  refine le_trans ?_ (Finset.single_le_sum (f := fun i => charge s i w)
     (fun i _ => charge_nonneg s i w) (Finset.mem_univ f))
  rw [EdenRect.charge,if_pos (show Nonempty (OptionFor f) from ⟨a⟩)]
  exact exp_le_exp.mpr (mul_le_mul_of_nonpos_left fee (by linarith))

theorem line_exit {n : ℕ} (hn : 0 < n) {s : ℝ} (hs : 0 < s) (w : Sample) :
    exp (-s * line n w) ≤ ∑ f : Schedule n 1, charge s f w := by
  obtain ⟨ds,hd⟩ := exists_path 0 ((n:ℤ),0)
  have pos := (exp_pos _).trans_le (first_exit hn hs w 0 ds hd)
  apply (le_log_iff_exp_le pos).mp
  have h : -log (∑ f : Schedule n 1, charge s f w) / s ≤ line n w := by
    unfold line
    apply le_ciInf
    intro j
    unfold passageTime
    apply le_csInf (path_costs_nonempty _ _ _)
    rintro _ ⟨p,hp,rfl⟩
    have low := (le_log_iff_exp_le pos).mpr (first_exit hn hs w j p hp)
    rw [div_le_iff₀ hs]
    linarith
  rw [div_le_iff₀ hs] at h
  linarith

theorem line_laplace {n : ℕ} (hn : 0 < n) {s : ℝ} (hs : 0 < s) {m : ℝ} (hm : m ≤ mu) :
    (∫ w, exp (-s * line n w) ∂law) ≤
      (8 * (n:ℝ)) * exp (-log (1+s) * (m * n)) := by
  have ie := (line_moments n).exp_integrable (by linarith : -s < 1)
  have ig (f : Schedule n 1) (_ : f ∈ Finset.univ) : Integrable (charge s f) law :=
    charge_integrable hs f
  refine (integral_mono ie (integrable_finsetSum Finset.univ ig) (line_exit hn hs)).trans ?_
  rw [integral_finsetSum _ ig]
  refine (Finset.sum_le_card_nsmul _ _ _ (fun f _ => charge_bound hn hs f)).trans ?_
  rw [Finset.card_univ,schedule_count hn,nsmul_eq_mul]
  simp only [pow_one,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one,one_mul]
  refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (by positivity)
  refine mul_le_mul_of_nonpos_left ?_ (neg_nonpos.mpr (log_nonneg (by linarith)))
  rw [mul_comm m]
  exact mul_le_mul_of_nonneg_left (hm.trans (EdenRect.upper hn)) (by positivity)

theorem exp_tail {X : Sample → ℝ} {u v k : ℝ} {A : Set Sample}
    (hI : Integrable (fun w => exp (X w)) law)
    (hA : ∀ w ∈ A, u ≤ X w)
    (h : (∫ w, exp (X w) ∂law) ≤ k * exp v) :
    law.real A ≤ k * exp (v-u) := by
  have h0 : 0 ≤ᵐ[law] fun w => exp (X w) :=
    Eventually.of_forall fun _ => (exp_pos _).le
  have inc : A ⊆ {w | exp u ≤ exp (X w)} := fun w hw => exp_le_exp.mpr (hA w hw)
  have z := mul_meas_ge_le_integral_of_nonneg h0 hI (exp u)
  apply (mul_le_mul_iff_left₀ (exp_pos u)).mp
  rw [mul_assoc,← exp_add,sub_add_cancel,mul_comm (law.real A)]
  exact ((mul_le_mul_of_nonneg_left (measureReal_mono inc) (exp_pos u).le).trans z).trans h

theorem fast {n : ℕ} (hn : 0 < n) {s : ℝ} (hs : 0 < s)
    {m : ℝ} (hm : m ≤ mu) (a : ℝ) :
    law.real {w | line n w < a} ≤
      (8 * (n:ℝ)) * exp (s * a - log (1+s) * (m * n)) := by
  rw [show s * a - log (1+s) * (m*n) = -log (1+s) * (m*n) - -s*a by ring]
  refine exp_tail (X := fun w => -s * line n w)
    ((line_moments n).exp_integrable (by linarith : -s < 1)) ?_ (line_laplace hn hs hm)
  intro w hw
  exact mul_le_mul_of_nonpos_left (le_of_lt hw) (neg_nonpos.mpr hs.le)

theorem slow {n : ℕ} {t : ℝ} (ht : 0 < t) (ht' : t < 1) {M : ℝ}
    (hm : (∫ w, point n w ∂law) ≤ M) (b : ℝ) :
    law.real {w | b < point n w} ≤ exp (-t*b - log (1-t) * M) := by
  have h := (point_moments n).log_moment ht'
  have hm' := mul_le_mul_of_nonneg_left hm
    (neg_nonneg.mpr (log_nonpos (by linarith : 0 ≤ 1-t) (by linarith)))
  rw [show -t*b - log (1-t)*M = -log (1-t)*M - t*b by ring,← one_mul (exp _)]
  refine exp_tail (X := fun w => t * point n w) ((point_moments n).exp_integrable ht') ?_ ?_
  · exact fun w hw => mul_le_mul_of_nonneg_left (le_of_lt hw) ht.le
  · rw [one_mul]
    by_cases q : 0 < ∫ w, exp (t * point n w) ∂law
    · exact (log_le_iff_le_exp q).mp (h.trans hm')
    · exact (le_of_not_gt q).trans (exp_pos _).le

end EdenV4
#print axioms EdenV4.first_exit
#print axioms EdenV4.line_exit
#print axioms EdenV4.line_laplace
#print axioms EdenV4.exp_tail
#print axioms EdenV4.fast
#print axioms EdenV4.slow
