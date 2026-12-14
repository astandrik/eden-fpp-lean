import PriceAddress
import PriceData13

/-! Binding the actual 13-row summaries to the integer recurrence and the policy limit.
CountsAtLeast witnesses remain external. No imported axiom asserts agreement with the graph. -/
namespace EdenPrices

open EdenFinal EdenInternal Data13

variable (T : Counts Cells Starts13) (V : Starts13 → ℤ)

/-- Single-advance degrees are positive labels. Multiple advances have negative labels.
A zero advance is rejected. -/
def degreeLabel (i : Cells) : ℤ :=
  if T.advance i = 1 then T.degree i else if 1 < T.advance i then -T.degree i else 0

def delta (s : Starts13) : ℤ := T.rounded V (start13 s) - V s

/-- Use -1 for the ordinary rows and the exact nonnegative remainder only on exceptions. -/
def residueLabel (i : Cells) : ℤ :=
  if T.advance i = 1 ∧ 35 ≤ T.degree i then
    (-T.numerator V (T.rounded V) i) % T.degree i
  else -1

theorem degree_bound (data : CountsAtLeast (degreeLabel T) degrees) (i : Cells) :
    1 ≤ T.advance i ∧ T.degree i ≤ 41 := by
  have check : validBins (Fintype.card Cells) goodDegree degrees = true := by
    rw [Fintype.card_fin]
    exact degrees_ok
  have h : -41 ≤ degreeLabel T i ∧ degreeLabel T i ≠ 0 ∧ degreeLabel T i ≤ 36 :=
    of_decide_eq_true (all_of_bins check data i)
  unfold degreeLabel at h
  split at h
  · omega
  · split at h <;> omega

/-- The degree histogram already accounts for all ordinary rows. -/
theorem regular_count (D : CountsAtLeast (degreeLabel T) degrees) :
    107586739 ≤ (Finset.univ.filter (fun i ↦ residueLabel T V i = -1)).card := by
  have data : CountsAtLeast (degreeLabel T) regular := by
    intro p hp
    apply D p
    exact List.mem_append_left _ hp
  have checked := regular_ok
  simp only [validBins, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    List.all_eq_true] at checked
  have bound := covered_card checked.1.1 data
  rw [checked.1.2] at bound
  refine bound.trans (Finset.card_le_card ?_)
  intro i hi
  obtain ⟨p,hp,e⟩ := List.mem_map.mp (Finset.mem_filter.mp hi).2
  have small : p.1 ≤ 34 := checked.2 p hp
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_univ _, ?_⟩
  unfold residueLabel
  rw [if_neg]
  intro bad
  rw [degreeLabel, if_pos bad.1] at e
  omega

/-- Only the 69 exceptional rows require price-dependent witnesses for the rounding bound. -/
theorem sl (D : CountsAtLeast (degreeLabel T) degrees)
    (R : CountsAtLeast (residueLabel T V) residues) (i : Cells) :
    0 ≤ T.slack V (T.rounded V) i ∧ T.slack V (T.rounded V) i ≤ T.advance i * 33 := by
  apply T.sl_of_exceptions V (degree_bound T D)
  intro j single large
  have data : CountsAtLeast (residueLabel T V) allResidues := by
    intro p hp
    rcases List.mem_cons.mp hp with rfl | rest
    · exact regular_count T V D
    · exact R _ rest
  have check : validBins (Fintype.card Cells) (fun x ↦ decide (x ≤ 33)) allResidues = true := by
    rw [Fintype.card_fin]
    exact residues_ok
  have h := all_of_bins check data j
  simpa only [decide_eq_true_eq, residueLabel, if_pos (And.intro single large)] using h

theorem bounds_of_deltas (data : CountsAtLeast (delta T V) deltas) (s : Starts13) :
    434953262 ≤ T.rounded V (start13 s) - V s ∧ T.rounded V (start13 s) - V s ≤ 434953314 := by
  have check : validBins (Fintype.card Starts13) goodDelta deltas = true := by
    rw [Fintype.card_fin]
    exact deltas_ok
  exact of_decide_eq_true (all_of_bins check data s)

theorem bounds_of_blocks (data : OnSlices (delta T V) blocks) (s : Starts13) :
    434953262 ≤ T.rounded V (start13 s) - V s ∧ T.rounded V (start13 s) - V s ≤ 434953314 :=
  bounds_of_cover blocks_ok data s (Nat.zero_le _)

theorem policy_of_bins (D : CountsAtLeast (degreeLabel T) degrees)
    (R : CountsAtLeast (residueLabel T V) residues)
    (B : CountsAtLeast (delta T V) deltas) :
    ∃ L : ℝ, Filter.Tendsto (fun n : ℕ ↦ strategy T n / n) Filter.atTop (nhds L) ∧
      434953229/1000000000 ≤ L ∧ L ≤ 434953314/1000000000 :=
  policy13 T V (T.rounded V) (sl T V D R) (bounds_of_deltas T V B)

theorem policy_of_blocks (D : CountsAtLeast (degreeLabel T) degrees)
    (R : CountsAtLeast (residueLabel T V) residues)
    (B : OnSlices (delta T V) blocks) :
    ∃ L : ℝ, Filter.Tendsto (fun n : ℕ ↦ strategy T n / n) Filter.atTop (nhds L) ∧
      434953229/1000000000 ≤ L ∧ L ≤ 434953314/1000000000 :=
  policy13 T V (T.rounded V) (sl T V D R) (bounds_of_blocks T V B)

end EdenPrices
