import ReadSymmetry
import SymMid4
import NumF4

namespace EdenReads
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

private theorem f4_row0 : rowOdd 4 8 LatticeNums.f4 0 = true := by decide +kernel
private theorem f4_row1 : rowOdd 4 8 LatticeNums.f4 1 = true := by decide +kernel
private theorem f4_row2 : rowOdd 4 8 LatticeNums.f4 2 = true := by decide +kernel
private theorem f4_row3 : rowOdd 4 8 LatticeNums.f4 3 = true := by decide +kernel

theorem f4_safe : OddSafe 4 LatticeNums.f4 := by
  apply odd_of_rows (k := 4) (x := LatticeNums.f4) (p := 18) mid_4
  intro a ha
  change a < 4 at ha
  have hh : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  rcases hh with rfl|rfl|rfl|rfl
  · exact f4_row0
  · exact f4_row1
  · exact f4_row2
  · exact f4_row3

theorem f4_odd : OddAt 4 LatticeNums.f4 := odd_safe f4_safe
#print axioms EdenReads.f4_odd

#print axioms EdenReads.f4_safe
end EdenReads
