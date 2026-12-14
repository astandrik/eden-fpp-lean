import PaperLower
import UpperComparison
import UpperChart

/-! Negative control for the independence of clocks in the planar upper bound.
A repeated eastward move satisfies the arithmetic and one-step supply tests.
Counting its copies as distinct choices would invalidate the local mean inequality. -/
namespace EdenReview.Repetition
open OAI.PlanarFPP EdenUpper EdenAxis MeasureTheory
noncomputable section

def front : Label := (0,0)
def east : Slot := ⟨front, .east⟩
def site : Finset Label := {front}

theorem misleading_price :
    (1000000000 : ℤ) + (∑ _ : Fin 5, ((0:ℤ) - 434953314 - 0)) ≤ 0 ∧
    east.site ∈ site ∧ Supplied site site 1 east ∧
    ¬Function.Injective (fun _ : Fin 5 => east) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · norm_num
  · simp [east,site]
  · refine ⟨⟨0,false⟩, ?_⟩
    intro b hb
    have eq : b = front := Finset.mem_singleton.mp hb
    subst b
    left
    simp [rebase, addr, Frame.act, Slot.target, east, front, Step.delta]
  · intro hinj
    have h : (0 : Fin 5) = 1 := hinj rfl
    exact (by decide : (0 : Fin 5) ≠ 1) h

/-- The expected passage time to the neighbour exceeds the spurious bound. -/
theorem one_edge :
    (1:ℝ)/5 < value ((1,0) : Vertex) {(0 : Vertex)} := by
  have eq : value ((1,0) : Vertex) {(0 : Vertex)} =
      ∫ w, point 1 w ∂law := by
    simp only [value, point, time_singleton, axis_scale, Nat.cast_one]
  rw [eq]
  have hi := mu_le_mean 1
  rw [Nat.cast_one, mul_one] at hi
  exact lt_of_lt_of_le ((by norm_num : (1:ℝ)/5 < 3843339737/10000000000).trans_le EdenPaper.lower) hi

/-- Dropping injectivity from the physical mean inequality is unsound. -/
theorem need_distinct_arrows :
    ¬ (∀ (m : ℕ) (B : Set Vertex) (a : Fin m → Move) (C : Fin m → Set Vertex),
       (∀ i, (a i).src ∈ B) → (∀ i, (C i).Nonempty) →
       (∀ i, C i ⊆ insert (a i).dst B) →
       (m : ℝ) * value ((1,0) : Vertex) B ≤
          1 + ∑ i, value ((1,0) : Vertex) (C i)) := by
  intro wrong
  let q : Vertex := (1,0)
  let a : Move := ⟨0,.east⟩
  have hd : a.dst = q := by simp [a, Move.dst, Step.delta, q]
  have h := wrong 5 {(0 : Vertex)} (fun _ => a) (fun _ => {q}) (fun _ => rfl)
    (fun _ => Set.singleton_nonempty _) (fun _ => by
      rw [hd]
      exact Set.singleton_subset_iff.mpr (Set.mem_insert _ _))
  have hz : value q {q} ≤ 0 := by
    simpa only [List.length_nil,Nat.cast_zero] using value_walk q q [] (by simp)
  simp only [q, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h
  change value ((1,0) : Vertex) {((1,0):Vertex)} ≤ 0 at hz
  norm_num at h
  linarith only [h, hz, one_edge]

end
end EdenReview.Repetition

#check EdenReview.Repetition.need_distinct_arrows
#print axioms EdenReview.Repetition.misleading_price
#print axioms EdenReview.Repetition.one_edge
#print axioms EdenReview.Repetition.need_distinct_arrows
