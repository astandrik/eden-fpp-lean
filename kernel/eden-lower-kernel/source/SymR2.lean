import ReadSymmetry
import SymMid2
import NumR2

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem R2_row0 : rowEven 6 6 LatticeNums.R2 0 = true := by decide +kernel
private theorem R2_row1 : rowEven 6 6 LatticeNums.R2 1 = true := by decide +kernel
private theorem R2_row2 : rowEven 6 6 LatticeNums.R2 2 = true := by decide +kernel
private theorem R2_row3 : rowEven 6 6 LatticeNums.R2 3 = true := by decide +kernel
private theorem R2_row4 : rowEven 6 6 LatticeNums.R2 4 = true := by decide +kernel
private theorem R2_row5 : rowEven 6 6 LatticeNums.R2 5 = true := by decide +kernel

theorem R2_even : EvenAt 2 LatticeNums.R2 := by
  apply even_of_rows (k := 2) (x := LatticeNums.R2) (p := 19) mid_2
  intro a ha
  change a < 6 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl
  · exact R2_row0
  · exact R2_row1
  · exact R2_row2
  · exact R2_row3
  · exact R2_row4
  · exact R2_row5

#print axioms EdenReads.R2_even
end EdenReads
