import BothRows7
import Chronology7
import ArticleV7

/-! Specializing the common event to the two verified inputs. -/
noncomputable section
namespace V7Front
open MeasureTheory IndependentAxis
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 39000

theorem combined :
    ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-1/10^5 ≤ law.real E ∧
    ∀ w ∈ E, (∀ n : ℕ, 0<n →
      V7Anytime.low n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ V7Anytime.high n) ∧
      Twelve w ∧
      (∀ t : ℝ, 0 ≤ t →
        cutoff (V7Formula.B (10^17/244709069338783178) (1/10^5)) t ≤ extent (axis w) t ∧
        extent (axis w) t ≤ extent (front w) t ∧
        extent (front w) t ≤ cutoff (V7Formula.A (40169171120966/10^14) (1/10^5)) t ∧
        (∀ n : ℕ, n ≤ extent (front w) t ↔ line n w ≤ t)) := by
  obtain ⟨E,he,pr,k⟩ := both_tables EdenArticle7.lower EdenArticle7.upper
  refine ⟨E,he,pr,?_⟩
  intro w hw
  obtain ⟨l,h,g,_,s⟩ := k w hw
  refine ⟨h,l,?_⟩
  intro t ht
  obtain ⟨a,b,c⟩ := s t ht
  exact ⟨a,b,c,fun n ↦ ((g t ht).2 n).2⟩

theorem rates {δ : ℝ} (hd : 0 < δ) (hd1 : δ ≤ 1) :
    Joint (40169171120966/10^14) (10^17/244709069338783178) δ :=
  shared (by norm_num) EdenArticle7.lower EdenArticle7.upper hd hd1

end V7Front
#check V7Front.combined
#print axioms V7Front.combined
#print axioms V7Front.rates
