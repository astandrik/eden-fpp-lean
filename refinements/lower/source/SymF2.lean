import ReadSymmetry
import SymMid2
import NumF2

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem f2_row0 : rowOdd 6 6 LatticeNums.f2 0 = true := by decide +kernel
private theorem f2_row1 : rowOdd 6 6 LatticeNums.f2 1 = true := by decide +kernel
private theorem f2_row2 : rowOdd 6 6 LatticeNums.f2 2 = true := by decide +kernel
private theorem f2_row3 : rowOdd 6 6 LatticeNums.f2 3 = true := by decide +kernel
private theorem f2_row4 : rowOdd 6 6 LatticeNums.f2 4 = true := by decide +kernel
private theorem f2_row5 : rowOdd 6 6 LatticeNums.f2 5 = true := by decide +kernel

theorem f2_safe : OddSafe 2 LatticeNums.f2 := by
  apply odd_of_rows (k := 2) (x := LatticeNums.f2) (p := 19) mid_2
  intro a ha
  change a < 6 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl
  · exact f2_row0
  · exact f2_row1
  · exact f2_row2
  · exact f2_row3
  · exact f2_row4
  · exact f2_row5

theorem f2_odd : OddAt 2 LatticeNums.f2 := odd_safe f2_safe
#print axioms EdenReads.f2_odd

#print axioms EdenReads.f2_safe
end EdenReads
