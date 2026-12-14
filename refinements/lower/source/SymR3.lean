import ReadSymmetry
import SymMid3
import NumR3

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem R3_row0 : rowEven 5 7 LatticeNums.R3 0 = true := by decide +kernel
private theorem R3_row1 : rowEven 5 7 LatticeNums.R3 1 = true := by decide +kernel
private theorem R3_row2 : rowEven 5 7 LatticeNums.R3 2 = true := by decide +kernel
private theorem R3_row3 : rowEven 5 7 LatticeNums.R3 3 = true := by decide +kernel
private theorem R3_row4 : rowEven 5 7 LatticeNums.R3 4 = true := by decide +kernel

theorem R3_even : EvenAt 3 LatticeNums.R3 := by
  apply even_of_rows (k := 3) (x := LatticeNums.R3) (p := 19) mid_3
  intro a ha
  change a < 5 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl
  · exact R3_row0
  · exact R3_row1
  · exact R3_row2
  · exact R3_row3
  · exact R3_row4

#print axioms EdenReads.R3_even
end EdenReads
