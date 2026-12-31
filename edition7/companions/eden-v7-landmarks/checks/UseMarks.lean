import StatementMarks
import AllRates7
import ArticleV7

/-! The application to the original v7 proof. No hypothesis on either
numerical endpoint occurs in the resulting statements. -/
noncomputable section
namespace EdenMarks7
open IndependentAxis MeasureTheory MarkStatement
set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 6600000
local instance : IsProbabilityMeasure law := IndependentAxis.probability

theorem forty_one (s : Finset ℕ) (pos : ∀ n ∈ s, 0<n) (hc : s.card ≤ 41) :
    MarkStatement.conclusion s (40169171120966/10^14) (10^17/244709069338783178) :=
  MarkStatement.general (by norm_num) EdenArticle7.lower EdenArticle7.upper s pos hc

theorem additional (s : Finset ℕ) (pos : ∀ n ∈ s, 0<n) (hc : s.card ≤ 23) :
    Scheduled7.extraEvent s :=
  Scheduled7.twenty_three EdenArticle7.lower EdenArticle7.upper s pos hc

theorem twelve : 1-(1:ℝ)/10^5 ≤ law.real {w | MarkStatement.table w} :=
  MarkStatement.at_rates EdenArticle7.lower EdenArticle7.upper

theorem example_million :
    1-(1:ℝ)/10^5 ≤ law.real {w |
      (396579 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 417489) ∧
      (2413028 ≤ D w 1000000 ∧ D w 1000000 ≤ R w 1000000 ∧ R w 1000000 ≤ 2509916)} := by
  refine twelve.trans (measureReal_mono ?_)
  intro w h
  have t : MarkStatement.table w := h
  exact ⟨t.2.2.2.1,t.2.2.2.2.2.2.2.2.2.1⟩

theorem common_with_table (s : Finset ℕ) (pos : ∀ n ∈ s, 0<n) (hc : s.card ≤ 23) :
    ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-(1:ℝ)/10^5 ≤ law.real E ∧
      ∀ w ∈ E, MarkStatement.table w ∧ V7Front.Grid w ∧
      ∀ m u : ℝ, 0 < m → m ≤ EdenAxis.mu → EdenAxis.mu ≤ u →
        V7Front.band (Scheduled7.A (s ∪ Scheduled7.schedule) m)
          (Scheduled7.B (s ∪ Scheduled7.schedule) u) w ∧
        V7Front.band (V7Formula.A m Scheduled7.budget) (V7Formula.B u Scheduled7.budget) w ∧
        (∀ t : ℝ, 0 ≤ t →
          endPoint (Scheduled7.B (s ∪ Scheduled7.schedule) u) t ≤ D w t ∧
          D w t ≤ R w t ∧ R w t ≤ endPoint (Scheduled7.A (s ∪ Scheduled7.schedule) m) t) := by
  have enough : (s ∪ Scheduled7.schedule).card ≤ 41 := by
    have e := Finset.card_union_le s Scheduled7.schedule
    rw [Scheduled7.frequency] at e
    omega
  have positive : ∀ n ∈ s ∪ Scheduled7.schedule, 0<n := by
    intro n hn
    rcases Finset.mem_union.mp hn with e|e
    · exact pos n e
    · exact Scheduled7.positive n e
  obtain ⟨E,me,pr,h⟩ := Scheduled7.all_rates (s ∪ Scheduled7.schedule) positive enough
  refine ⟨E,me,pr,?_⟩
  intro w hw
  obtain ⟨_,g,all⟩ := h w hw
  have obs := all V7Anytime.lowerRate V7Anytime.upperRate (by norm_num [V7Anytime.lowerRate])
    EdenArticle7.lower EdenArticle7.upper
  have sub : Scheduled7.schedule ⊆ s ∪ Scheduled7.schedule :=
    fun _ hx ↦ Finset.mem_union.mpr (Or.inr hx)
  refine ⟨Scheduled7.table_ok sub obs.2.2.2.1 g,g,?_⟩
  intro m u hp lo hi
  obtain ⟨a,b,_,_,t⟩ := all m u hp lo hi
  exact ⟨a,b,t⟩

#check common_with_table
#print axioms common_with_table
#check forty_one
#check additional
#check twelve
#check example_million
#print axioms forty_one
#print axioms additional
#print axioms twelve
#print axioms example_million
end EdenMarks7
