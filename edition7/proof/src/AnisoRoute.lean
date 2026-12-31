import AnisoPlan

/-! Exponential charges for stopped anisotropic schedules. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths Real
open scoped Topology Classical
noncomputable section
namespace EdenSkew
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability
variable {k n : ℕ} {g : Grid}

abbrev OptionFor (g : Grid) (f : Plan k) :=
  {ds : List Step // (∀ w, score g g.start k f w ≤ pathCost (weights w) 0 ds) ∧
    (bonds 0 ds).Nodup}

def supportFor (g : Grid) (f : Plan k) (b : OptionFor g f) :=
  (bonds 0 b.val).toFinset

def cheapest (g : Grid) (f : Plan k) : Sample → ℝ :=
  F (supportFor g f) (fun _ => 0)

theorem option_cost {f : Plan k} (a : OptionFor g f) (w : Sample) :
    (∑ e ∈ supportFor g f a, max 0 (w e)) + (0:ℝ) = pathCost (weights w) 0 a.val := by
  rw [pathCost_finset a.property.2,add_zero]
  rfl

theorem option_upper {f : Plan k} (a : OptionFor g f) (w : Sample) :
    cheapest g f w ≤ pathCost (weights w) 0 a.val := by
  rw [← option_cost a w]
  apply ciInf_le
  refine ⟨0,?_⟩
  rintro _ ⟨b,rfl⟩
  exact (pathCost_nonneg (fun _ => le_max_left 0 _) 0 b.val).trans_eq (option_cost b w).symm

theorem option_moments (g : Grid) (f : Plan k) [Nonempty (OptionFor g f)] :
    Moments (cheapest g f) := F_moments _ _ fun _ => le_rfl

theorem option_lower (g : Grid) (f : Plan k) [Nonempty (OptionFor g f)] :
    expected g k f ≤ ∫ w, cheapest g f w ∂law := by
  obtain ⟨hi,hk⟩ := score_mean g g.start k f
  rw [← hk]
  apply integral_mono hi (option_moments g f).integrable
  intro w
  change score g g.start k f w ≤ cheapest g f w
  unfold cheapest F
  apply le_ciInf
  intro b
  exact (b.property.1 w).trans_eq (option_cost b w).symm

open Real
open scoped Classical

def charge (g : Grid) (s : ℝ) (f : Plan k) (w : Sample) : ℝ :=
  if Nonempty (OptionFor g f) then exp (-s * cheapest g f w) else 0

theorem charge_nonneg (g : Grid) (s : ℝ) (f : Plan k) (w : Sample) :
    0 ≤ charge g s f w := by
  unfold charge
  split
  · exact (exp_pos _).le
  · exact le_rfl

theorem charge_integrable (g : Grid) {s : ℝ} (hs : 0 < s) (f : Plan k) :
    Integrable (charge g s f) law := by
  unfold charge
  by_cases h : Nonempty (OptionFor g f)
  · simp only [if_pos h]
    exact (option_moments g f).exp_integrable (by linarith)
  · simp only [if_neg h]
    exact integrable_const _

theorem charge_bound (g : Grid) {s : ℝ} (hs : 0 < s) (f : Plan k) :
    (∫ w, charge g s f w ∂law) ≤
    exp (-log (1+s) * expected g k f) := by
  by_cases h : Nonempty (OptionFor g f)
  · simp only [charge, if_pos h]
    have e := (option_moments g f).log_moment (by linarith : -s < 1)
    rw [sub_neg_eq_add] at e
    have m := mul_le_mul_of_nonpos_left (option_lower g f)
      (neg_nonpos.mpr (log_nonneg (show 1 ≤ 1+s by linarith)))
    by_cases q : 0 < ∫ w, exp (-s * cheapest g f w) ∂law
    · exact (log_le_iff_le_exp q).mp (e.trans m)
    · exact (le_of_not_gt q).trans (exp_pos _).le
  · simp only [charge, if_neg h,integral_zero]
    exact (exp_pos _).le

def threshold (L k : ℕ) : ℝ := ((k:ℝ)-1) * L

def weight (g : Grid) (k : ℕ) (θ : ℝ) (f : Plan n) :=
  if n = 2*k then (1:ℝ) else
    exp (θ * ((progress g n f : ℝ) - threshold g.L k))

theorem weight_pos (g : Grid) (k : ℕ) (θ : ℝ) (f : Plan n) : 0 < weight g k θ f := by
  unfold weight
  split
  · exact one_pos
  · exact exp_pos _

def fee (g : Grid) (k : ℕ) (s θ : ℝ) (w : Sample) :=
  ∑ r ∈ Finset.range (2*k+1), ∑ f : Plan r, weight g k θ f * charge g s f w

theorem pass_cost (g : Grid) {s θ : ℝ} (hs : 0 < s) (ht : 0 ≤ θ) (w : Sample)
    (ds : List Step) (hx : (0 : Vertex) + displacement ds = (k*g.L) • axis) :
    exp (-s * pathCost (weights w) 0 ds) ≤ fee g k s θ w := by
  have ha : Allowed Set.univ 0 ((k*g.L) • axis) ds :=
    ⟨hx,fun _ _ => Set.mem_univ _⟩
  obtain ⟨es,he,hn,_,hc⟩ := simplify_route ha
  obtain ⟨n,le,f,hit,bound⟩ := stop g (2*k) g.start 0 es g.start_in
  let a : OptionFor g f := ⟨es,bound,hn⟩
  have pay : cheapest g f w ≤ pathCost (weights w) 0 ds :=
    (option_upper a w).trans (hc _ (fun _ => le_max_left _ _))
  have high : (1:ℝ) ≤ weight g k θ f := by
    unfold weight
    by_cases eq : n=2*k
    · rw [if_pos eq]
    rw [if_neg eq,one_le_exp_iff]
    have reach := hit.resolve_left eq
    rw [he.1,axis_scale] at reach
    simp only [Grid.start] at reach
    have eqn := g.split
    have cmp : ((k*g.L:ℕ):ℤ) - ((g.L:ℕ):ℤ) ≤ progress g n f := by omega
    apply mul_nonneg ht (sub_nonneg.mpr _)
    unfold threshold
    rw [sub_mul,one_mul]
    exact_mod_cast cmp
  have pos (j : ℕ) (jplan : Plan j) : 0 ≤ weight g k θ jplan * charge g s jplan w :=
    mul_nonneg (weight_pos ..).le (charge_nonneg ..)
  unfold fee
  refine le_trans ?_ (Finset.single_le_sum (f := fun j =>
    ∑ jplan : Plan j, weight g k θ jplan * charge g s jplan w)
    (fun j _ => Finset.sum_nonneg (fun jplan _ => pos j jplan)) (Finset.mem_range.mpr (Nat.lt_succ_of_le le)))
  refine le_trans ?_ (Finset.single_le_sum (f := fun jplan : Plan n =>
    weight g k θ jplan * charge g s jplan w) (fun jplan _ => pos n jplan) (Finset.mem_univ f))
  rw [EdenSkew.charge, if_pos (show Nonempty (OptionFor g f) from ⟨a⟩)]
  exact (exp_le_exp.mpr (mul_le_mul_of_nonpos_left pay (by linarith))).trans
    (le_mul_of_one_le_left (exp_pos _).le high)

theorem pass_point (g : Grid) {s θ : ℝ} (hs : 0 < s) (ht : 0 ≤ θ) (w : Sample) :
    exp (-s * point (k*g.L) w) ≤ fee g k s θ w := by
  obtain ⟨ds,hd⟩ := exists_path 0 ((k*g.L) • axis)
  have pos := (exp_pos _).trans_le (pass_cost (k := k) g hs ht w ds hd)
  apply (le_log_iff_exp_le pos).mp
  have key : -log (fee g k s θ w) / s ≤ point (k*g.L) w := by
    unfold point passageTime
    apply le_csInf (path_costs_nonempty _ _ _)
    rintro _ ⟨p,hp,rfl⟩
    have low := (le_log_iff_exp_le pos).mpr (pass_cost (k := k) g hs ht w p hp)
    rw [div_le_iff₀ hs]
    linarith
  rw [div_le_iff₀ hs] at key
  linarith

end EdenSkew
#print axioms EdenSkew.charge_bound
#print axioms EdenSkew.pass_point
