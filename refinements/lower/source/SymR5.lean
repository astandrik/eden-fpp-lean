import ReadSymmetry
import SymMid5
import NumR5

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem R5_row0 : rowEven 4 9 LatticeNums.R5 0 = true := by decide +kernel
private theorem R5_row1 : rowEven 4 9 LatticeNums.R5 1 = true := by decide +kernel
private theorem R5_row2 : rowEven 4 9 LatticeNums.R5 2 = true := by decide +kernel
private theorem R5_row3 : rowEven 4 9 LatticeNums.R5 3 = true := by decide +kernel

theorem R5_even : EvenAt 5 LatticeNums.R5 := by
  apply even_of_rows (k := 5) (x := LatticeNums.R5) (p := 20) mid_5
  intro a ha
  change a < 4 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  rcases hh with rfl|rfl|rfl|rfl
  · exact R5_row0
  · exact R5_row1
  · exact R5_row2
  · exact R5_row3

#print axioms EdenReads.R5_even
end EdenReads
