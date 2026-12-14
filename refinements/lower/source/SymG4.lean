import ReadSymmetry
import SymMid4
import NumG4

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem g4_row0 : rowEven 4 8 LatticeNums.g4 0 = true := by decide +kernel
private theorem g4_row1 : rowEven 4 8 LatticeNums.g4 1 = true := by decide +kernel
private theorem g4_row2 : rowEven 4 8 LatticeNums.g4 2 = true := by decide +kernel
private theorem g4_row3 : rowEven 4 8 LatticeNums.g4 3 = true := by decide +kernel

theorem g4_even : EvenAt 4 LatticeNums.g4 := by
  apply even_of_rows (k := 4) (x := LatticeNums.g4) (p := 18) mid_4
  intro a ha
  change a < 4 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  rcases hh with rfl|rfl|rfl|rfl
  · exact g4_row0
  · exact g4_row1
  · exact g4_row2
  · exact g4_row3

#print axioms EdenReads.g4_even
end EdenReads
