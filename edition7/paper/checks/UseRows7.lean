import Rows7
import Adaptive7
import ArticleV7

/-! Application to the independently checked endpoints. -/
open MeasureTheory IndependentAxis
set_option autoImplicit false
theorem V7Anytime.concrete :
    1-1/10^5 ≤ law.real {w |
      (242 ≤ line 1000 w ∧ line 1000 w ≤ passage 1000 w ∧ passage 1000 w ≤ 733) ∧
      (3440 ≤ line 10000 w ∧ line 10000 w ≤ passage 10000 w ∧ passage 10000 w ≤ 5085) ∧
      (38190 ≤ line 100000 w ∧ line 100000 w ≤ passage 100000 w ∧ passage 100000 w ≤ 44133) ∧
      (395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 419544) ∧
      (3994484 ≤ line 10000000 w ∧ line 10000000 w ≤ passage 10000000 w ∧ passage 10000000 w ≤ 4122894) ∧
      (40094422 ≤ line 100000000 w ∧ line 100000000 w ≤ passage 100000000 w ∧ passage 100000000 w ≤ 40986168)} :=
  V7Anytime.table EdenArticle7.lower EdenArticle7.upper

#check V7Anytime.concrete
#print axioms V7Anytime.concrete

theorem V7Anytime.observed
    (N : IndependentAxis.Field → ℕ) (hs : Measurable N) (pos : ∀ w, 0<N w) :
    MeasurableSet (V7Anytime.Selected N V7Anytime.low V7Anytime.high) ∧
    1-1/10^5 ≤ law.real (V7Anytime.Selected N V7Anytime.low V7Anytime.high) :=
  V7Anytime.data_dependent EdenArticle7.lower EdenArticle7.upper N hs pos
    V7Anytime.low V7Anytime.high (fun _ _ ↦ ⟨le_rfl,le_rfl⟩)

#check V7Anytime.observed
#print axioms V7Anytime.observed
