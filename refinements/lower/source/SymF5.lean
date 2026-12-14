import ReadSymmetry
import SymMid5
import NumF5

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem f5_row0 : rowOdd 4 9 LatticeNums.f5 0 = true := by decide +kernel
private theorem f5_row1 : rowOdd 4 9 LatticeNums.f5 1 = true := by decide +kernel
private theorem f5_row2 : rowOdd 4 9 LatticeNums.f5 2 = true := by decide +kernel
private theorem f5_row3 : rowOdd 4 9 LatticeNums.f5 3 = true := by decide +kernel

theorem f5_safe : OddSafe 5 LatticeNums.f5 := by
  apply odd_of_rows (k := 5) (x := LatticeNums.f5) (p := 20) mid_5
  intro a ha
  change a < 4 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  rcases hh with rfl|rfl|rfl|rfl
  · exact f5_row0
  · exact f5_row1
  · exact f5_row2
  · exact f5_row3

theorem f5_odd : OddAt 5 LatticeNums.f5 := odd_safe f5_safe
#print axioms EdenReads.f5_odd

#print axioms EdenReads.f5_safe
end EdenReads
