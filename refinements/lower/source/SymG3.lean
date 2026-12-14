import ReadSymmetry
import SymMid3
import NumG3

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem g3_row0 : rowEven 5 7 LatticeNums.g3 0 = true := by decide +kernel
private theorem g3_row1 : rowEven 5 7 LatticeNums.g3 1 = true := by decide +kernel
private theorem g3_row2 : rowEven 5 7 LatticeNums.g3 2 = true := by decide +kernel
private theorem g3_row3 : rowEven 5 7 LatticeNums.g3 3 = true := by decide +kernel
private theorem g3_row4 : rowEven 5 7 LatticeNums.g3 4 = true := by decide +kernel

theorem g3_even : EvenAt 3 LatticeNums.g3 := by
  apply even_of_rows (k := 3) (x := LatticeNums.g3) (p := 19) mid_3
  intro a ha
  change a < 5 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl
  · exact g3_row0
  · exact g3_row1
  · exact g3_row2
  · exact g3_row3
  · exact g3_row4

#print axioms EdenReads.g3_even
end EdenReads
