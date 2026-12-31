import BandFade
import BandSup

/-! The moment inequality charges a minimum over a whole fixed itinerary before any sum over itineraries. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

open scoped Classical

def ticket (L g : ℕ) (s : ℝ) {k : ℕ} (f : Moves k) (w : Sample) : ℝ :=
  if Nonempty (Attempt L g f) then exp (-s * value L g f w) else 0

def common (B s : ℝ) (g : ℕ) := exp (-log (1+s) * (B-priceRope (g-1)))

variable {L g k J : ℕ} {B m s : ℝ}

theorem ticket_pos (f : Moves k) (w : Sample) : 0 ≤ ticket L g s f w := by
  unfold ticket
  split
  · exact (exp_pos _).le
  exact le_rfl

theorem ticket_int (hs : 0<s) (f : Moves k) : Integrable (ticket L g s f) law := by
  unfold ticket
  by_cases h : Nonempty (Attempt L g f)
  · simp only [if_pos h]
    exact (mgf f).exp_integrable (by linarith)
  · simp only [if_neg h]
    exact integrable_const _

theorem single (j : ℤ) (h : 1/3 ≤ log (1+s) * (m*g)) :
    exp (-log (1+s) * amount g J B m j) ≤ common B s g * fade J j := by
  have p : exp (-(log (1+s)*(m*g))) ≤ 3/4 := by
    rw [Real.exp_neg,inv_le_iff_one_le_mul₀ (exp_pos _)]
    linarith only [h,Real.add_one_le_exp (log (1+s)*(m*g))]
  rw [amount,show -log (1+s) * (B-priceRope (g-1)+m*g*extra J j) =
    -log (1+s) * (B-priceRope (g-1)) + (extra J j:ℝ) * -(log (1+s)*(m*g)) by ring,
    exp_add,exp_nat_mul]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (exp_pos _).le p _) (exp_pos _).le

theorem ticket_bound (hs : 0<s) (due : ∀ f : Moves k, Nonempty (Attempt L g f) →
    (∑ i, amount g J B m (f i)) ≤ ∫ w, value L g f w ∂law)
    (h : 1/3 ≤ log (1+s) * (m*g)) (f : Moves k) :
    (∫ w, ticket L g s f w ∂law) ≤ common B s g ^ k * ∏ i, fade J (f i) := by
  have r : 0 ≤ common B s g ^ k * ∏ i, fade J (f i) :=
    mul_nonneg (pow_nonneg (exp_pos _).le _) (prod_nonneg fun _ _ ↦ positive _ _)
  by_cases x : Nonempty (Attempt L g f)
  · simp only [ticket,if_pos x]
    have e := (mgf (L:=L) (g:=g) f).log_moment (by linarith : -s < 1)
    rw [sub_neg_eq_add] at e
    have c := mul_le_mul_of_nonpos_left (due f x)
      (neg_nonpos.mpr (log_nonneg (show 1≤1+s by linarith)))
    by_cases z : 0 < ∫ w, exp (-s * value L g f w) ∂law
    · refine ((log_le_iff_le_exp z).mp (e.trans c)).trans ?_
      rw [mul_sum,Real.exp_sum]
      refine le_trans (prod_le_prod (fun _ _ ↦ (exp_pos _).le)
        (fun i _ ↦ single (B:=B) (J:=J) (f i) h)) ?_
      rw [prod_mul_distrib,prod_const,card_univ,Fintype.card_fin]
    exact (le_of_not_gt z).trans r
  simpa only [ticket,if_neg x,integral_zero] using r

theorem budget (hs : 0<s) (due : ∀ f : Moves k, Nonempty (Attempt L g f) →
    (∑ i, amount g J B m (f i)) ≤ ∫ w, value L g f w ∂law)
    (h : 1/3 ≤ log (1+s) * (m*g)) (I : Finset (Moves k)) :
    ∑ f ∈ I, (∫ w, ticket L g s f w ∂law) ≤ (common B s g*(2*J+7))^k := by
  apply le_trans (sum_le_sum fun f _ ↦ ticket_bound hs due h f)
  rw [← mul_sum,mul_pow]
  exact mul_le_mul_of_nonneg_left (all_bound J k I) (pow_nonneg (exp_pos _).le _)

theorem any_route (hg : 0<g) (hs : 0<s) (w : Sample) (z : ℝ)
    (cap : ∀ f : Moves k, ticket L g s f w ≤ z)
    (ds : List Step) (he : ((k*L:ℕ):ℤ) ≤ ((0:Vertex)+displacement ds).1) :
    exp (-s * pathCost (weights w) 0 ds) ≤ z := by
  let A : Allowed Set.univ 0 ((0:Vertex)+displacement ds) ds := ⟨rfl,fun _ _ ↦ Set.mem_univ _⟩
  obtain ⟨es,h,hn,_,cost⟩ := simplify_route A
  have h1 : (0:Vertex).1 + (k:ℤ)*L ≤ ((0:Vertex)+displacement es).1 := by
    rw [h.1,Prod.fst_zero,zero_add,← Nat.cast_mul]
    exact he
  obtain ⟨f,hf⟩ := existence (L:=L) hg 0 0 es (by simp [spans]) h1
  let a : Attempt L g f := ⟨es,hf,hn⟩
  have le : value L g f w ≤ pathCost (weights w) 0 ds :=
    (within a w).trans (cost _ (fun _ ↦ le_max_left _ _))
  apply le_trans _ (cap f)
  rw [ticket,if_pos (show Nonempty (Attempt L g f) from ⟨a⟩)]
  exact exp_le_exp.mpr (mul_le_mul_of_nonpos_left le (by linarith))

theorem any_point (hg : 0<g) (hs : 0<s) (w : Sample) (z : ℝ)
    (cap : ∀ f : Moves k, ticket L g s f w ≤ z) (y : Vertex)
    (hy : ((k*L:ℕ):ℤ) ≤ y.1) :
    exp (-s*passageTime (weights w) 0 y) ≤ z := by
  obtain ⟨ds,hd⟩ := exists_path 0 y
  have pos := (exp_pos _).trans_le (any_route hg hs w z cap ds (by rw [hd];exact hy))
  apply (le_log_iff_exp_le pos).mp
  have key : -log z/s ≤ passageTime (weights w) 0 y := by
    apply le_csInf (path_costs_nonempty _ _ _)
    rintro _ ⟨p,hp,rfl⟩
    have low := (le_log_iff_exp_le pos).mpr (any_route hg hs w z cap p (by rw [hp];exact hy))
    rw [div_le_iff₀ hs]
    linarith
  rw [div_le_iff₀ hs] at key
  linarith

end EdenBands
#print axioms EdenBands.ticket_bound
#print axioms EdenBands.budget
#print axioms EdenBands.any_point
