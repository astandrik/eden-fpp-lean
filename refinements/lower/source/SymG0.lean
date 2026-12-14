import ReadSymmetry
import SymMid0
import NumG0

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem g0_row0 : rowEven 14 4 LatticeNums.g0 0 = true := by decide +kernel
private theorem g0_row1 : rowEven 14 4 LatticeNums.g0 1 = true := by decide +kernel
private theorem g0_row2 : rowEven 14 4 LatticeNums.g0 2 = true := by decide +kernel
private theorem g0_row3 : rowEven 14 4 LatticeNums.g0 3 = true := by decide +kernel
private theorem g0_row4 : rowEven 14 4 LatticeNums.g0 4 = true := by decide +kernel
private theorem g0_row5 : rowEven 14 4 LatticeNums.g0 5 = true := by decide +kernel
private theorem g0_row6 : rowEven 14 4 LatticeNums.g0 6 = true := by decide +kernel
private theorem g0_row7 : rowEven 14 4 LatticeNums.g0 7 = true := by decide +kernel
private theorem g0_row8 : rowEven 14 4 LatticeNums.g0 8 = true := by decide +kernel
private theorem g0_row9 : rowEven 14 4 LatticeNums.g0 9 = true := by decide +kernel
private theorem g0_row10 : rowEven 14 4 LatticeNums.g0 10 = true := by decide +kernel
private theorem g0_row11 : rowEven 14 4 LatticeNums.g0 11 = true := by decide +kernel
private theorem g0_row12 : rowEven 14 4 LatticeNums.g0 12 = true := by decide +kernel
private theorem g0_row13 : rowEven 14 4 LatticeNums.g0 13 = true := by decide +kernel

theorem g0_even : EvenAt 0 LatticeNums.g0 := by
  apply even_of_rows (k := 0) (x := LatticeNums.g0) (p := 20) mid_0
  intro a ha
  change a < 14 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 ∨ a = 8 ∨ a = 9 ∨ a = 10 ∨ a = 11 ∨ a = 12 ∨ a = 13 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact g0_row0
  · exact g0_row1
  · exact g0_row2
  · exact g0_row3
  · exact g0_row4
  · exact g0_row5
  · exact g0_row6
  · exact g0_row7
  · exact g0_row8
  · exact g0_row9
  · exact g0_row10
  · exact g0_row11
  · exact g0_row12
  · exact g0_row13

#print axioms EdenReads.g0_even
end EdenReads
