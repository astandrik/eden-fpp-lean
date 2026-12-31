import Q7SepSector00
import Q7SepSector01
import Q7SepSector02
import Q7SepSector03
import Q7SepSector04
import Q7SepSector05
import Q7SepSector06
import Q7SepSector07
import Q7SepSector08
import Q7SepSector09
import Q7SepSector10
import Q7SepSector11
import Q7SepSector12
import Q7SepSector13
import Q7SepSector14
import Q7SepSector15
import Q7SepSector16

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem all_checked : Checks := by
  intro d m n h
  have lim : d ≤ 16 := h.1
  interval_cases d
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

theorem covered : Windows := checked all_checked

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.all_checked
#print axioms EdenQuad.GridFee.covered
