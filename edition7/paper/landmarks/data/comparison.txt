import FrontRows7
import Rows7

/-! One event, one error budget for both tables. -/
noncomputable section
namespace V7Front
open IndependentAxis MeasureTheory V7Anytime FrontCalculations
set_option autoImplicit false
set_option maxHeartbeats 4800000
set_option maxRecDepth 35000

def Twelve (w : IndependentAxis.Field) : Prop :=
  Within 1000 242 733 w ∧
  Within 10000 3440 5085 w ∧
  Within 100000 38190 44133 w ∧
  Within 1000000 395000 419544 w ∧
  Within 10000000 3994484 4122894 w ∧
  Within 100000000 40094422 40986168 w ∧
  Located 1000 1490 3267 w ∧
  Located 10000 20912 27362 w ∧
  Located 100000 232294 257075 w ∧
  Located 1000000 2404860 2516544 w ∧
  Located 10000000 24329038 24984901 w ∧
  Located 100000000 244236126 249246645 w

theorem twelve_of_band {w : IndependentAxis.Field} (h : band low high w) (g : Grid w) :
    Twelve w := by
  have row {n : ℕ} {a b : ℝ} (hn : 0<n) (r : Bounds n a b) : Within n a b w := by
    obtain ⟨l,p,u⟩ := h n hn
    exact ⟨r.1.trans l,p,u.trans r.2⟩
  exact ⟨row (by decide) row0,row (by decide) row1,row (by decide) row2,
    row (by decide) row3,row (by decide) row4,row (by decide) row5,
    position0 w h g,position1 w h g,position2 w h g,
    position3 w h g,position4 w h g,position5 w h g⟩

theorem both_tables (lo : lowerRate ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upperRate) :
    ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-1/10^5 ≤ law.real E ∧
      ∀ w ∈ E, Twelve w ∧ band low high w ∧ Grid w ∧
        band (V7Formula.A lowerRate δ) (V7Formula.B upperRate δ) w ∧
        ∀ t : ℝ, 0 ≤ t →
          cutoff (V7Formula.B upperRate δ) t ≤ extent (axis w) t ∧
          extent (axis w) t ≤ extent (front w) t ∧
          extent (front w) t ≤ cutoff (V7Formula.A lowerRate δ) t := by
  obtain ⟨_,_,E,he,pr,u⟩ := shared (by norm_num [lowerRate]) lo hi
    (by norm_num [δ] : 0 < δ) (by norm_num [δ])
  refine ⟨E,he,pr,?_⟩
  intro w hw
  obtain ⟨a,b,_,g,s⟩ := u w hw
  exact ⟨twelve_of_band b g,b,g,a,s⟩

end V7Front
#check V7Front.both_tables
#print axioms V7Front.twelve_of_band
#print axioms V7Front.both_tables
