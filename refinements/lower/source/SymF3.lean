import ReadSymmetry
import SymMid3
import NumF3

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem f3_row0 : rowOdd 5 7 LatticeNums.f3 0 = true := by decide +kernel
private theorem f3_row1 : rowOdd 5 7 LatticeNums.f3 1 = true := by decide +kernel
private theorem f3_row2 : rowOdd 5 7 LatticeNums.f3 2 = true := by decide +kernel
private theorem f3_row3 : rowOdd 5 7 LatticeNums.f3 3 = true := by decide +kernel
private theorem f3_row4 : rowOdd 5 7 LatticeNums.f3 4 = true := by decide +kernel

theorem f3_safe : OddSafe 3 LatticeNums.f3 := by
  apply odd_of_rows (k := 3) (x := LatticeNums.f3) (p := 19) mid_3
  intro a ha
  change a < 5 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl
  · exact f3_row0
  · exact f3_row1
  · exact f3_row2
  · exact f3_row3
  · exact f3_row4

theorem f3_odd : OddAt 3 LatticeNums.f3 := odd_safe f3_safe
#print axioms EdenReads.f3_odd

#print axioms EdenReads.f3_safe
end EdenReads
