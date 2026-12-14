import ReadSymmetry
import SymMid2
import NumG2

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem g2_row0 : rowEven 6 6 LatticeNums.g2 0 = true := by decide +kernel
private theorem g2_row1 : rowEven 6 6 LatticeNums.g2 1 = true := by decide +kernel
private theorem g2_row2 : rowEven 6 6 LatticeNums.g2 2 = true := by decide +kernel
private theorem g2_row3 : rowEven 6 6 LatticeNums.g2 3 = true := by decide +kernel
private theorem g2_row4 : rowEven 6 6 LatticeNums.g2 4 = true := by decide +kernel
private theorem g2_row5 : rowEven 6 6 LatticeNums.g2 5 = true := by decide +kernel

theorem g2_even : EvenAt 2 LatticeNums.g2 := by
  apply even_of_rows (k := 2) (x := LatticeNums.g2) (p := 19) mid_2
  intro a ha
  change a < 6 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl
  · exact g2_row0
  · exact g2_row1
  · exact g2_row2
  · exact g2_row3
  · exact g2_row4
  · exact g2_row5

#print axioms EdenReads.g2_even
end EdenReads
