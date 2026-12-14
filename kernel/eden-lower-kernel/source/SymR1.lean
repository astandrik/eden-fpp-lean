import ReadSymmetry
import SymMid1
import NumR1

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem R1_row0 : rowEven 9 5 LatticeNums.R1 0 = true := by decide +kernel
private theorem R1_row1 : rowEven 9 5 LatticeNums.R1 1 = true := by decide +kernel
private theorem R1_row2 : rowEven 9 5 LatticeNums.R1 2 = true := by decide +kernel
private theorem R1_row3 : rowEven 9 5 LatticeNums.R1 3 = true := by decide +kernel
private theorem R1_row4 : rowEven 9 5 LatticeNums.R1 4 = true := by decide +kernel
private theorem R1_row5 : rowEven 9 5 LatticeNums.R1 5 = true := by decide +kernel
private theorem R1_row6 : rowEven 9 5 LatticeNums.R1 6 = true := by decide +kernel
private theorem R1_row7 : rowEven 9 5 LatticeNums.R1 7 = true := by decide +kernel
private theorem R1_row8 : rowEven 9 5 LatticeNums.R1 8 = true := by decide +kernel

theorem R1_even : EvenAt 1 LatticeNums.R1 := by
  apply even_of_rows (k := 1) (x := LatticeNums.R1) (p := 20) mid_1
  intro a ha
  change a < 9 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 ∨ a = 8 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact R1_row0
  · exact R1_row1
  · exact R1_row2
  · exact R1_row3
  · exact R1_row4
  · exact R1_row5
  · exact R1_row6
  · exact R1_row7
  · exact R1_row8

#print axioms EdenReads.R1_even
end EdenReads
