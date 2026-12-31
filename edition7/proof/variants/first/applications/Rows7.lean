import Anytime7

/-! Six integer windows on one event, with the two explicit rate inputs.
They are also valid when the distance is chosen after observing the field. -/
noncomputable section
namespace V7Anytime
open IndependentAxis MeasureTheory
set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000
set_option exponentiation.threshold 20000000

def Within (n : ℕ) (a b : ℝ) (w : IndependentAxis.Field) : Prop :=
  a ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ b

theorem row0 : Bounds 1000 242 733 := by
  apply checked (k:=13) (j:=38) (p:=20215056864171/1000000000000)
    (t:=1498932688931/500000000000) (r:=52188314147/125000000000)
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ, EdenDistance.bend, Finset.sum_range_succ]

theorem row1 : Bounds 10000 3440 5085 := by
  apply checked (k:=17) (j:=45) (p:=63925622720599/1000000000000)
    (t:=3360029234281/1000000000000) (r:=2889295947/20000000000)
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ, EdenDistance.bend, Finset.sum_range_succ]

theorem row2 : Bounds 100000 38190 44133 := by
  apply checked (k:=20) (j:=51) (p:=202150568641701/1000000000000)
    (t:=18433913883/5000000000) (r:=4930450229/100000000000)
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ, EdenDistance.bend, Finset.sum_range_succ]

theorem row3 : Bounds 1000000 395000 419544 := by
  apply checked (k:=23) (j:=58) (p:=19976757100187/31250000000)
    (t:=15947389557/4000000000) (r:=3331586261/200000000000)
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ, EdenDistance.bend, Finset.sum_range_succ]

theorem row4 : Bounds 10000000 3994484 4122894 := by
  apply checked (k:=27) (j:=65) (p:=505376421604251/250000000000)
    (t:=2132929746059/500000000000) (r:=5584625231/1000000000000)
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ, EdenDistance.bend, Finset.sum_range_succ]

theorem row5 : Bounds 100000000 40094422 40986168 := by
  apply checked (k:=30) (j:=71) (p:=1598140568014959/250000000000)
    (t:=565963264951/125000000000) (r:=186084201/100000000000)
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ, EdenDistance.bend, Finset.sum_range_succ]

theorem table (lo : lowerRate ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upperRate) :
    1-1/10^5 ≤ law.real {w |
      Within 1000 242 733 w ∧
      Within 10000 3440 5085 w ∧
      Within 100000 38190 44133 w ∧
      Within 1000000 395000 419544 w ∧
      Within 10000000 3994484 4122894 w ∧
      Within 100000000 40094422 40986168 w} := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  refine (simultaneous lo hi).trans (measureReal_mono ?_)
  intro w hw
  have row {n : ℕ} {a b : ℝ} (hn : 0<n) (h : Bounds n a b) : Within n a b w := by
    obtain ⟨l,p,u⟩ := hw n hn
    exact ⟨h.1.trans l,p,u.trans h.2⟩
  exact ⟨row (by decide) row0,
         row (by decide) row1,
         row (by decide) row2,
         row (by decide) row3,
         row (by decide) row4,
         row (by decide) row5⟩

end V7Anytime
#check V7Anytime.table
#print axioms V7Anytime.row0
#print axioms V7Anytime.row1
#print axioms V7Anytime.row2
#print axioms V7Anytime.row3
#print axioms V7Anytime.row4
#print axioms V7Anytime.row5
#print axioms V7Anytime.table
