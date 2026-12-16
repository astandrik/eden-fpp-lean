import PriceCheck

/-! The generic layer shared by all row-major matrices of radius 0 through 16. -/
namespace EdenPrice.Lanes

set_option autoImplicit false
set_option maxHeartbeats 1000000
set_option maxRecDepth 30000

def fromRows (rows : List Triple) (i : ℕ) : Triple := rows[i]?.getD ⟨0,0,0⟩

def rowsOK (rows : List Triple) : Bool :=
  rows.all (fun r ↦ small 133 59 r.x && small 133 59 r.y && small 133 59 r.z)

theorem valid_rows (rows : List Triple) (ok : rowsOK rows = true) :
    ∀ i < rows.length, Valid (fromRows rows i) := by
  intro i hi
  have h := List.all_eq_true.mp ok rows[i] (List.getElem_mem _)
  unfold fromRows
  rw [List.getElem?_eq_getElem hi]
  change Valid rows[i]
  simpa only [Valid,Bool.and_eq_true,and_assoc] using h

def sliceCheck (d : ℕ) (coeff : List Triple) (plan : List Job) : Bool :=
  plan.all (rowCheck d (fromRows coeff))

theorem slice_sound (d : ℕ) (hd : d ≤ 16) (coeff : List Triple)
    (count : coeff.length = 3*(133+d)) (valid : rowsOK coeff = true) (plan : List Job)
    (ok : sliceCheck d coeff plan = true) :
    ∀ j ∈ plan, ∀ k < 156, j.2.2.2.testBit k = true →
      BlockBound d (fun i ↦ rowAt (fromRows coeff i)) j.1 j.2.1 k j.2.2.1 := by
  apply plan_sound d hd _ _ plan ok
  rw [← count]
  exact valid_rows coeff valid

theorem by_rows (d : ℕ) (hd : d ≤ 16) (coeff : List Triple)
    (count : coeff.length = 3*(133+d)) (valid : rowsOK coeff = true)
    (row : Job) (ok : rowCheck d (fromRows coeff) row = true) :
    ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound d (fun i ↦ rowAt (fromRows coeff i)) row.1 row.2.1 k row.2.2.1 := by
  exact row_sound d hd _ (fun i hi ↦ valid_rows coeff valid i (by omega)) row ok

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.slice_sound
