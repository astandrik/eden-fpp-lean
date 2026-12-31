import RectGlue

/-! Hold all exits fixed before averaging. The lower comparison adds expectations
of square distances. It does not factor their joint distribution. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def score (L : ℕ) (x : Vertex) : (k : ℕ) → Schedule L k → Sample → ℝ
  | 0, _, _ => 0
  | k+1, f, w =>
    restricted (square L x) x (Loc x (f 0)) w +
      score L (Loc x (f 0)) k (fun i => f i.succ) w

theorem score_le {L k : ℕ} {x : Vertex} {ds : List Step} {f : Schedule L k}
    (r : Route L x k f ds) (w : Sample) :
    score L x k f w ≤ pathCost (weights w) x ds := by
  induction k generalizing x ds with
  | zero => exact pathCost_nonneg (fun _ => le_max_left _ _) _ _
  | succ k ih =>
    obtain ⟨a,b,rfl,h,t⟩ := r
    rw [pathCost_append,h.1,score]
    exact add_le_add (restricted_le_cost h w) (ih t)

theorem score_lower {L k : ℕ} (hl : 0 < L) {x : Vertex} {ds : List Step}
    {f : Schedule L k} (r : Route L x k f ds) :
    Integrable (score L x k f) law ∧
    (k : ℝ) * (L * U L) ≤ ∫ w, score L x k f w ∂law := by
  induction k generalizing x ds with
  | zero =>
    have hs : score L x 0 f = fun _ => 0 := rfl
    rw [hs]
    exact ⟨integrable_const _, by simp⟩
  | succ k ih =>
    obtain ⟨a,b,rfl,h,t⟩ := r
    obtain ⟨hi,hk⟩ := ih t
    have h1 := restricted_integrable _ _ _ ⟨a,h⟩
    refine ⟨h1.add hi,?_⟩
    simp only [score]
    rw [integral_add h1 hi,Nat.cast_succ,add_mul,one_mul,add_comm]
    exact add_le_add (local_mean hl x (f 0) ⟨a,h⟩) hk

/-- An option must have no repeated bond in the entire walk. -/
abbrev OptionFor {L k : ℕ} (f : Schedule L k) :=
  {ds // Route L 0 k f ds ∧ (bonds 0 ds).Nodup}

def supportFor {L k : ℕ} (f : Schedule L k) (b : OptionFor f) :=
  (bonds 0 b.val).toFinset

def cheapest {L k : ℕ} (f : Schedule L k) : Sample → ℝ :=
  F (supportFor f) (fun _ => 0)

theorem option_cost {L k : ℕ} {f : Schedule L k} (a : OptionFor f) (w : Sample) :
    (∑ e ∈ supportFor f a, max 0 (w e)) + (0:ℝ) = pathCost (weights w) 0 a.val := by
  rw [pathCost_finset a.property.2,add_zero]
  rfl

theorem option_upper {L k : ℕ} {f : Schedule L k} (a : OptionFor f) (w : Sample) :
    cheapest f w ≤ pathCost (weights w) 0 a.val := by
  rw [← option_cost a w]
  apply ciInf_le
  refine ⟨0,?_⟩
  rintro _ ⟨b,rfl⟩
  exact (pathCost_nonneg (fun _ => le_max_left 0 _) 0 b.val).trans_eq (option_cost b w).symm

theorem option_moments {L k : ℕ} (f : Schedule L k) [Nonempty (OptionFor f)] :
    Moments (cheapest f) := F_moments _ _ fun _ => le_rfl

theorem option_lower {L k : ℕ} (hl : 0 < L) (f : Schedule L k) [Nonempty (OptionFor f)] :
    (k : ℝ) * (L * U L) ≤ ∫ w, cheapest f w ∂law := by
  obtain ⟨a⟩ := (inferInstance : Nonempty (OptionFor f))
  obtain ⟨hi,hk⟩ := score_lower hl a.property.1
  refine hk.trans (integral_mono hi (option_moments f).integrable ?_)
  intro w
  change score L 0 k f w ≤ cheapest f w
  unfold cheapest F
  apply le_ciInf
  intro b
  exact (score_le b.property.1 w).trans_eq (option_cost b w).symm

end EdenRect
#print axioms EdenRect.option_lower
#print axioms EdenRect.option_upper
#print axioms EdenRect.option_moments
