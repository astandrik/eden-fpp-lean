import RectRoute

/-! Sum over the deterministic lists of exits. The log-moment estimate applies to
a minimum over options without any assignment of fresh edge weights. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

open Real
open scoped Classical

def charge (s : ℝ) {L k : ℕ} (f : Schedule L k) (w : Sample) : ℝ :=
  if Nonempty (OptionFor f) then exp (-s * cheapest f w) else 0

theorem charge_nonneg {L k : ℕ} (s : ℝ) (f : Schedule L k) (w : Sample) :
    0 ≤ charge s f w := by
  unfold charge
  split
  · exact (exp_pos _).le
  · exact le_rfl

theorem charge_integrable {L k : ℕ} {s : ℝ} (hs : 0 < s) (f : Schedule L k) :
    Integrable (charge s f) law := by
  unfold charge
  by_cases h : Nonempty (OptionFor f)
  · simp only [if_pos h]
    exact (option_moments f).exp_integrable (by linarith)
  · simp only [if_neg h]
    exact integrable_const _

theorem charge_bound {L k : ℕ} (hl : 0 < L) {s : ℝ} (hs : 0 < s) (f : Schedule L k) :
    (∫ w, charge s f w ∂law) ≤ exp (-log (1+s) * (k * (L * U L))) := by
  by_cases h : Nonempty (OptionFor f)
  · simp only [charge, if_pos h]
    have e := (option_moments f).log_moment (by linarith : -s < 1)
    rw [sub_neg_eq_add] at e
    have m := mul_le_mul_of_nonpos_left (option_lower hl f)
      (neg_nonpos.mpr (log_nonneg (show 1 ≤ 1+s by linarith)))
    by_cases q : 0 < ∫ w, exp (-s * cheapest f w) ∂law
    · exact (log_le_iff_le_exp q).mp (e.trans m)
    · exact (le_of_not_gt q).trans (exp_pos _).le
  · simp only [charge, if_neg h,integral_zero]
    exact (exp_pos _).le

theorem union_cost {L k : ℕ} (hl : 0 < L) {s : ℝ} (hs : 0 < s) (w : Sample)
    (ds : List Step) (hx : (0 : Vertex) + displacement ds = (k*L) • axis) :
    exp (-s * pathCost (weights w) 0 ds) ≤ ∑ f : Schedule L k, charge s f w := by
  have ha : Allowed Set.univ 0 ((k*L) • axis) ds :=
    ⟨hx,fun _ _ => Set.mem_univ _⟩
  obtain ⟨es,he,hn,_,hc⟩ := simplify_route ha
  have far' : Away (k*L) 0 (0+displacement es) := by
    rw [he.1,axis_scale]
    exact Or.inr (Or.inl (by simp))
  obtain ⟨f,hf⟩ := schedule_exists hl k 0 es far'
  let a : OptionFor f := ⟨es,hf,hn⟩
  have fee : cheapest f w ≤ pathCost (weights w) 0 ds :=
    (option_upper a w).trans (hc _ (fun _ => le_max_left _ _))
  refine le_trans ?_ (Finset.single_le_sum (f := fun i => charge s i w)
     (fun i _ => charge_nonneg s i w) (Finset.mem_univ f))
  rw [charge, if_pos (show Nonempty (OptionFor f) from ⟨a⟩)]
  exact exp_le_exp.mpr (mul_le_mul_of_nonpos_left fee (by linarith))

theorem union_point {L k : ℕ} (hl : 0 < L) {s : ℝ} (hs : 0 < s) (w : Sample) :
    exp (-s * point (k*L) w) ≤ ∑ f : Schedule L k, charge s f w := by
  obtain ⟨ds,hd⟩ := exists_path 0 ((k*L) • axis)
  have pos := (exp_pos _).trans_le (union_cost (k := k) hl hs w ds hd)
  apply (le_log_iff_exp_le pos).mp
  have key : -log (∑ f : Schedule L k, charge s f w) / s ≤ point (k*L) w := by
    unfold point passageTime
    apply le_csInf (path_costs_nonempty _ _ _)
    rintro _ ⟨p,hp,rfl⟩
    have low := (le_log_iff_exp_le pos).mpr (union_cost (k := k) hl hs w p hp)
    rw [div_le_iff₀ hs]
    linarith
  rw [div_le_iff₀ hs] at key
  linarith

end EdenRect
#print axioms EdenRect.charge_bound
#print axioms EdenRect.union_point
