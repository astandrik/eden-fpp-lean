import MarkRows7

/-! A fixed table and room for 23 further prespecified distances. All
statements concern the same product field and the same measurable event. -/
noncomputable section
namespace Scheduled7
open IndependentAxis MeasureTheory V7Front
open V7Anytime (lowerRate upperRate)
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000
local instance : IsProbabilityMeasure law := IndependentAxis.probability

def extraEvent (s : Finset ℕ) : Prop :=
  ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-(1:ℝ)/10^5 ≤ law.real E ∧ ∀ w ∈ E,
    table w ∧ band (V7Formula.A lowerRate budget) (V7Formula.B upperRate budget) w ∧
    band V7Anytime.low V7Anytime.high w ∧
    (∀ n ∈ s, earlyMark lowerRate n ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ lateMark upperRate n) ∧
    (∀ t : ℝ, 0 ≤ t →
      cutoff (B (s ∪ schedule) upperRate) t ≤ extent (axis w) t ∧
      extent (axis w) t ≤ extent (front w) t ∧
      extent (front w) t ≤ cutoff (A (s ∪ schedule) lowerRate) t ∧
      (∀ n, n ≤ extent (front w) t ↔ line n w ≤ t))

theorem twenty_three (lo : lowerRate ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upperRate)
    (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) (hc : s.card ≤ 23) : extraEvent s := by
  have total : (s ∪ schedule).card ≤ 41 := by
    have a := Finset.card_union_le s schedule
    rw [frequency] at a
    omega
  have pos : ∀ n ∈ s ∪ schedule, 0<n := by
    intro n hn
    rcases Finset.mem_union.mp hn with e|e
    · exact hs n e
    · exact positive n e
  have sub : schedule ⊆ s ∪ schedule := fun _ m ↦ Finset.mem_union.mpr (Or.inr m)
  obtain ⟨_,_,_,_,E,me,pe,h⟩ :=
    forty_one (by norm_num [lowerRate]) lo hi (s ∪ schedule) pos total
  refine ⟨E,me,pe,?_⟩
  intro w hw
  obtain ⟨_,old,fixed,more,_,g,spatial⟩ := h w hw
  refine ⟨table_ok sub more g,old,fixed,fun n hn ↦ more n (Finset.mem_union.mpr (Or.inl hn)),?_⟩
  intro t ht
  obtain ⟨l,h1,r⟩ := spatial t ht
  exact ⟨l,h1,r,fun n ↦ ((g t ht).2 n).2⟩

theorem readings (lo : lowerRate ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upperRate) :
    1-(1:ℝ)/10^5 ≤ law.real {w | table w} := by
  obtain ⟨E,_,pr,h⟩ := twenty_three lo hi ∅ (by simp) (by simp)
  exact pr.trans (measureReal_mono (fun w hw ↦ (h w hw).1))

#check forty_one
#check without_inputs
#check twenty_three
#check readings
#print axioms forty_one
#print axioms without_inputs
#print axioms twenty_three
#print axioms readings
end Scheduled7
