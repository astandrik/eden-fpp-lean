import ReadSymmetry
import SymMid0
import NumF0

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem f0_row0 : rowOdd 14 4 LatticeNums.f0 0 = true := by decide +kernel
private theorem f0_row1 : rowOdd 14 4 LatticeNums.f0 1 = true := by decide +kernel
private theorem f0_row2 : rowOdd 14 4 LatticeNums.f0 2 = true := by decide +kernel
private theorem f0_row3 : rowOdd 14 4 LatticeNums.f0 3 = true := by decide +kernel
private theorem f0_row4 : rowOdd 14 4 LatticeNums.f0 4 = true := by decide +kernel
private theorem f0_row5 : rowOdd 14 4 LatticeNums.f0 5 = true := by decide +kernel
private theorem f0_row6 : rowOdd 14 4 LatticeNums.f0 6 = true := by decide +kernel
private theorem f0_row7 : rowOdd 14 4 LatticeNums.f0 7 = true := by decide +kernel
private theorem f0_row8 : rowOdd 14 4 LatticeNums.f0 8 = true := by decide +kernel
private theorem f0_row9 : rowOdd 14 4 LatticeNums.f0 9 = true := by decide +kernel
private theorem f0_row10 : rowOdd 14 4 LatticeNums.f0 10 = true := by decide +kernel
private theorem f0_row11 : rowOdd 14 4 LatticeNums.f0 11 = true := by decide +kernel
private theorem f0_row12 : rowOdd 14 4 LatticeNums.f0 12 = true := by decide +kernel
private theorem f0_row13 : rowOdd 14 4 LatticeNums.f0 13 = true := by decide +kernel

theorem f0_safe : OddSafe 0 LatticeNums.f0 := by
  apply odd_of_rows (k := 0) (x := LatticeNums.f0) (p := 20) mid_0
  intro a ha
  change a < 14 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 ∨ a = 8 ∨ a = 9 ∨ a = 10 ∨ a = 11 ∨ a = 12 ∨ a = 13 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact f0_row0
  · exact f0_row1
  · exact f0_row2
  · exact f0_row3
  · exact f0_row4
  · exact f0_row5
  · exact f0_row6
  · exact f0_row7
  · exact f0_row8
  · exact f0_row9
  · exact f0_row10
  · exact f0_row11
  · exact f0_row12
  · exact f0_row13

theorem f0_odd : OddAt 0 LatticeNums.f0 := odd_safe f0_safe
#print axioms EdenReads.f0_odd

#print axioms EdenReads.f0_safe
end EdenReads
