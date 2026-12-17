import WallValue

/-! Drift on the open list gives a bound on the original static mean. -/
open EdenRect OAI.PlanarFPP MeasureTheory
noncomputable section
namespace EdenWall
set_option autoImplicit false
set_option maxHeartbeats 1400000

variable {L : ℕ} {F : List ℤ → ℝ} {r B : ℝ}

theorem progress (hl : 0 < L)
    (finish : ∀ hs, fits L hs → 2*(L:ℤ) ∈ hs → 2*(L:ℝ) ≤ F hs)
    (speed : ∀ hs, fits L hs → pending L hs → drift F hs ≤ r)
    (k : ℕ) (hs : List ℤ) (h : fits L hs)
    (fuel : (nodes L).card ≤ (sites L hs).card + k) :
    2*(L:ℝ) - F hs ≤ r * value L k hs := by
  induction k generalizing hs with
  | zero =>
    have hit := exhausted h (by simpa using fuel)
    rw [value,mul_zero]
    exact sub_nonpos.mpr (finish hs h hit)
  | succ k ih =>
    by_cases hit : 2*(L:ℤ) ∈ hs
    · rw [value,if_pos hit,mul_zero]
      exact sub_nonpos.mpr (finish hs h hit)
    have hp := unhit h hit
    have pos : 0 < ((boundaryEdges L (sites L hs)).card : ℝ) := by
      exact_mod_cast Finset.card_pos.mpr (active_some (origin h) (miss_point h hp))
    have a := speed hs h hp
    rw [← drift_sum hl h] at a
    have b : (∑ e ∈ boundaryEdges L (sites L hs),
        (2*(L:ℝ) - F (after L hs e.val))) ≤
        ∑ e ∈ boundaryEdges L (sites L hs), r * value L k (after L hs e.val) := by
      apply Finset.sum_le_sum
      intro e he
      have inc := less_fuel h hp he
      exact ih _ (step_ok h hp he).1 (by omega)
    rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul] at a
    rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,← Finset.mul_sum] at b
    rw [value,if_neg hit,← mul_div_assoc,le_div_iff₀ pos]
    linarith only [a,b]

theorem progress_flat (hl : 0 < L)
    (finish : ∀ hs, fits L hs → 2*(L:ℤ) ∈ hs → 2*(L:ℝ) ≤ F hs)
    (speed : ∀ hs, fits L hs → pending L hs → drift F hs ≤ r) :
    2*(L:ℝ) - F (flat L) ≤ r * wallMean L :=
  progress hl finish speed _ _ (flat_fits L) (by omega)

theorem static_bound (hl : 0 < L) (hr : 0 < r)
    (initial : F (flat L) ≤ B)
    (finish : ∀ hs, fits L hs → 2*(L:ℤ) ∈ hs → 2*(L:ℝ) ≤ F hs)
    (speed : ∀ hs, fits L hs → pending L hs → drift F hs ≤ r) :
    (2*(L:ℝ) - B) / (r * (2*(L:ℝ))) ≤ U L := by
  rw [← div_div]
  apply le_trans _ (wall_le_U L)
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [div_le_iff₀ hr, mul_comm (wallMean L) r]
  exact (sub_le_sub_left initial _).trans (progress_flat hl finish speed)

theorem scaled_bound (hl : 0 < L) {v eps : ℝ}
    (hr : 0 < v + ((2*(L:ℝ)+2) * eps)/4)
    (initial : F (List.replicate (2*L+1) 0) ≤ B)
    (lower : ∀ hs : List ℤ, hs.length = 2*L+1 →
      (∀ i ∈ hs, 0 ≤ i ∧ i ≤ 2*(L:ℤ)) → ∀ j ∈ hs, (j:ℝ) ≤ F hs)
    (speed : ∀ hs : List ℤ, hs.length = 2*L+1 →
      (∀ i ∈ hs, 0 ≤ i ∧ i < 2*(L:ℤ)) →
      4 * drift F hs ≤ 4*v + ((hs.length:ℝ)+1)*eps) :
    (2*(L:ℝ) - B) / ((v + ((2*(L:ℝ)+2) * eps)/4) * (2*(L:ℝ))) ≤ U L := by
  apply static_bound hl hr initial
  · intro hs h he
    have t := lower hs h.1 h.2 _ he
    push_cast at t
    exact t
  · intro hs h hp
    have t := speed hs h.1 (fun i hi => ⟨(h.2 i hi).1,hp i hi⟩)
    rw [h.1] at t
    push_cast at t
    linarith only [t]

/-- Exact conversion for the proposed scale. No enumeration of the rows
or vertices occurs. The three hypotheses concern only integer lists. -/
theorem proposal (F : List ℤ → ℝ)
    (initial : F (List.replicate 200000001 0) ≤ 40000)
    (lower : ∀ hs : List ℤ, hs.length = 200000001 →
      (∀ i ∈ hs, 0 ≤ i ∧ i ≤ 200000000) → ∀ j ∈ hs, (j:ℝ) ≤ F hs)
    (speed : ∀ hs : List ℤ, hs.length = 200000001 →
      (∀ i ∈ hs, 0 ≤ i ∧ i < 200000000) →
      4 * drift F hs ≤ 4*(2558/1000) + ((hs.length:ℝ)+1)*(1/50000000000)) :
    (99980000000:ℝ) / 255900000001 ≤ U 100000000 := by
  have h := scaled_bound (L := 100000000) (F := F) (B := 40000)
    (v := 2558/1000) (eps := 1/50000000000)
    (by norm_num) (by norm_num) initial lower speed
  refine le_trans ?_ h
  norm_num

end EdenWall
#check EdenWall.scaled_bound
#print axioms EdenWall.progress_flat
#print axioms EdenWall.static_bound
#print axioms EdenWall.scaled_bound
#check EdenWall.proposal
#print axioms EdenWall.proposal
