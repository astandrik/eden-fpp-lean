import ReadSymmetry
import SymMid5
import NumG5

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem g5_row0 : rowEven 4 9 LatticeNums.g5 0 = true := by decide +kernel
private theorem g5_row1 : rowEven 4 9 LatticeNums.g5 1 = true := by decide +kernel
private theorem g5_row2 : rowEven 4 9 LatticeNums.g5 2 = true := by decide +kernel
private theorem g5_row3 : rowEven 4 9 LatticeNums.g5 3 = true := by decide +kernel

theorem g5_even : EvenAt 5 LatticeNums.g5 := by
  apply even_of_rows (k := 5) (x := LatticeNums.g5) (p := 20) mid_5
  intro a ha
  change a < 4 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  rcases hh with rfl|rfl|rfl|rfl
  · exact g5_row0
  · exact g5_row1
  · exact g5_row2
  · exact g5_row3

#print axioms EdenReads.g5_even
end EdenReads
