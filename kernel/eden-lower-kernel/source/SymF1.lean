import ReadSymmetry
import SymMid1
import NumF1

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem f1_row0 : rowOdd 9 5 LatticeNums.f1 0 = true := by decide +kernel
private theorem f1_row1 : rowOdd 9 5 LatticeNums.f1 1 = true := by decide +kernel
private theorem f1_row2 : rowOdd 9 5 LatticeNums.f1 2 = true := by decide +kernel
private theorem f1_row3 : rowOdd 9 5 LatticeNums.f1 3 = true := by decide +kernel
private theorem f1_row4 : rowOdd 9 5 LatticeNums.f1 4 = true := by decide +kernel
private theorem f1_row5 : rowOdd 9 5 LatticeNums.f1 5 = true := by decide +kernel
private theorem f1_row6 : rowOdd 9 5 LatticeNums.f1 6 = true := by decide +kernel
private theorem f1_row7 : rowOdd 9 5 LatticeNums.f1 7 = true := by decide +kernel
private theorem f1_row8 : rowOdd 9 5 LatticeNums.f1 8 = true := by decide +kernel

theorem f1_safe : OddSafe 1 LatticeNums.f1 := by
  apply odd_of_rows (k := 1) (x := LatticeNums.f1) (p := 20) mid_1
  intro a ha
  change a < 9 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 ∨ a = 8 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact f1_row0
  · exact f1_row1
  · exact f1_row2
  · exact f1_row3
  · exact f1_row4
  · exact f1_row5
  · exact f1_row6
  · exact f1_row7
  · exact f1_row8

theorem f1_odd : OddAt 1 LatticeNums.f1 := odd_safe f1_safe
#print axioms EdenReads.f1_odd

#print axioms EdenReads.f1_safe
end EdenReads
