import ReadSymmetry
import SymMid4
import NumR4

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem R4_row0 : rowEven 4 8 LatticeNums.R4 0 = true := by decide +kernel
private theorem R4_row1 : rowEven 4 8 LatticeNums.R4 1 = true := by decide +kernel
private theorem R4_row2 : rowEven 4 8 LatticeNums.R4 2 = true := by decide +kernel
private theorem R4_row3 : rowEven 4 8 LatticeNums.R4 3 = true := by decide +kernel

theorem R4_even : EvenAt 4 LatticeNums.R4 := by
  apply even_of_rows (k := 4) (x := LatticeNums.R4) (p := 18) mid_4
  intro a ha
  change a < 4 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  rcases hh with rfl|rfl|rfl|rfl
  · exact R4_row0
  · exact R4_row1
  · exact R4_row2
  · exact R4_row3

#print axioms EdenReads.R4_even
end EdenReads
