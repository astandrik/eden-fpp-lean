import WallSum

/-! A deterministic truncated Bellman recurrence for the open wall. Its value
is bounded by the original static point expectation at every fuel. -/
open EdenRect OAI.PlanarFPP MeasureTheory
noncomputable section
namespace EdenWall
set_option autoImplicit false
set_option maxHeartbeats 1200000

variable {L : ℕ} {hs : List ℤ}

def flat (L : ℕ) : List ℤ := List.replicate (2*L+1) 0

theorem flat_fits (L : ℕ) : fits L (flat L) := by
  refine ⟨List.length_replicate, ?_⟩
  intro i hi
  have e : i = 0 := (List.mem_replicate.mp hi).2
  omega

theorem unhit (h : fits L hs) (miss : 2*(L:ℤ) ∉ hs) : pending L hs := by
  intro i hi
  have ne : i ≠ 2*(L:ℤ) := fun e => miss (e ▸ hi)
  exact lt_of_le_of_ne (h.2 i hi).2 ne

def value (L : ℕ) : ℕ → List ℤ → ℝ
  | 0, _ => 0
  | k+1, hs =>
    if 2*(L:ℤ) ∈ hs then 0 else
      (1 + ∑ e ∈ boundaryEdges L (sites L hs), value L k (after L hs e.val)) /
        (boundaryEdges L (sites L hs)).card

def wallMean (L : ℕ) := value L (nodes L).card (flat L)

theorem compare (L k : ℕ) (hs : List ℤ) (h : fits L hs) :
    value L k hs ≤ expected L (sites L hs) := by
  induction k generalizing hs with
  | zero => exact expected_nonnegative h
  | succ k ih =>
    by_cases hit : 2*(L:ℤ) ∈ hs
    · rw [value, if_pos hit]
      exact expected_nonnegative h
    have hp := unhit h hit
    rw [value, if_neg hit, mean_equation (origin h) (miss_point h hp)]
    apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
    apply add_le_add_right
    apply Finset.sum_le_sum
    intro e he
    obtain ⟨next,sub⟩ := step_ok h hp he
    exact (ih _ next).trans (expected_antitone (expand_sub (origin h)) sub)

theorem wall_le_static (L : ℕ) :
    wallMean L ≤ ∫ w, trip L w ∂EdenAxis.law := by
  rw [mean_equiv]
  exact (compare L _ _ (flat_fits L)).trans
    (expected_antitone (Finset.mem_singleton_self _) (Finset.singleton_subset_iff.mpr
      (origin (flat_fits L))))

theorem wall_le_U (L : ℕ) : wallMean L / (2*(L:ℝ)) ≤ U L :=
  div_le_div_of_nonneg_right (wall_le_static L) (by positivity)

theorem less_fuel (h : fits L hs) (hp : pending L hs) {e : Chord L}
    (he : e ∈ boundaryEdges L (sites L hs)) :
    (sites L hs).card < (sites L (after L hs e.val)).card :=
  (expand_strict he).trans_le (Finset.card_le_card (step_ok h hp he).2)

theorem exhausted (h : fits L hs) (hf : (nodes L).card ≤ (sites L hs).card) :
    2*(L:ℤ) ∈ hs := by
  by_contra miss
  have eq := Finset.eq_of_subset_of_card_le (show sites L hs ⊆ nodes L from
    Finset.filter_subset _ _) hf
  exact miss_point h (unhit h miss) (eq.symm ▸ target_mem L)

theorem stable (L k : ℕ) (hs : List ℤ) (h : fits L hs)
    (fuel : (nodes L).card ≤ (sites L hs).card + k) (t : ℕ) :
    value L (k+t) hs = value L k hs := by
  induction k generalizing hs with
  | zero =>
    have hit := exhausted h (by simpa using fuel)
    cases t with
    | zero => rfl
    | succ t => simp [value,hit]
  | succ k ih =>
    by_cases hit : 2*(L:ℤ) ∈ hs
    · simp [Nat.succ_add,value,hit]
    rw [Nat.succ_add,value,if_neg hit,value,if_neg hit]
    congr 2
    apply Finset.sum_congr rfl
    intro e he
    have hp := unhit h hit
    have inc := less_fuel h hp he
    exact ih _ (step_ok h hp he).1 (by omega)

end EdenWall
#check EdenWall.wall_le_static
#print axioms EdenWall.wall_le_static
#print axioms EdenWall.stable
