import PriceCover0
import PriceCover1
import PriceCover2
import PriceCover3
import PriceBridge

/-! Individual gap checks used before the common spread starts at d=4. -/

namespace EdenPrice
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 2500000

def smallPlanAt : ℕ → List (ℕ × ℕ × ℕ × ℕ)
  | 0 => plan0
  | 1 => plan1
  | 2 => plan2
  | 3 => plan3
  | _ => []

theorem certified_of_small_plan (d : ℕ) (hd : d ≤ 3) (A : ℕ → ℕ → ℤ)
    (tests : ∀ row ∈ smallPlanAt d, ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound d A row.1 row.2.1 k row.2.2.1) :
    Certified g01 d A := by
  have e : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by omega
  rcases e with rfl | rfl | rfl | rfl
  · exact certified_of_plan0 A tests
  · exact certified_of_plan1 A tests
  · exact certified_of_plan2 A tests
  · exact certified_of_plan3 A tests

theorem certified_of_small_numbers (d : ℕ) (hd : d ≤ 3) (coeff : List Triple)
    (count : coeff.length = 3*(133+d)) (valid : Lanes.rowsOK coeff = true)
    (ok : Lanes.sliceCheck d coeff (smallPlanAt d) = true) :
    Certified g01 d (fun i ↦ Lanes.rowAt (Lanes.fromRows coeff i)) :=
  certified_of_small_plan d hd _
    (Lanes.slice_sound d (by omega) coeff count valid (smallPlanAt d) ok)

end EdenPrice

#check EdenPrice.certified_of_small_numbers
#print axioms EdenPrice.certified_of_small_plan
#print axioms EdenPrice.certified_of_small_numbers
