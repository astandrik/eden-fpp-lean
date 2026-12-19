import SepSector00
import SepSector01
import SepSector02
import SepSector03
import SepSector04
import SepSector05
import SepSector06
import SepSector07
import SepSector08
import SepSector09
import SepSector10
import SepSector11
import SepSector12
import SepSector13
import SepSector14
import SepSector15
import SepSector16

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem all_checked : Checks := by
  intro d m n h
  have hd : d ≤ 16 := h.1
  rcases (show d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 ∨ d=8 ∨ d=9 ∨ d=10 ∨ d=11 ∨ d=12 ∨ d=13 ∨ d=14 ∨ d=15 ∨ d=16 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact sector00 m n h
  · exact sector01 m n h
  · exact sector02 m n h
  · exact sector03 m n h
  · exact sector04 m n h
  · exact sector05 m n h
  · exact sector06 m n h
  · exact sector07 m n h
  · exact sector08 m n h
  · exact sector09 m n h
  · exact sector10 m n h
  · exact sector11 m n h
  · exact sector12 m n h
  · exact sector13 m n h
  · exact sector14 m n h
  · exact sector15 m n h
  · exact sector16 m n h

theorem lower6 : (401428788382:ℝ)/10^12 ≤ EdenAxis.mu :=
  from_checks all_checked

theorem requested : (401401002706:ℝ)/10^12 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num) lower6


end EdenTri.GridFee
#print axioms EdenTri.GridFee.all_checked
#print axioms EdenTri.GridFee.lower6
#print axioms EdenTri.GridFee.requested
#check EdenTri.GridFee.lower6
#check EdenTri.GridFee.requested
