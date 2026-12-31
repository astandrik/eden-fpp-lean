import Q7TriSector00
import Q7TriSector01
import Q7TriSector02
import Q7TriSector03
import Q7TriSector04
import Q7TriSector05
import Q7TriSector06
import Q7TriSector07
import Q7TriSector08
import Q7TriSector09
import Q7TriSector10
import Q7TriSector11
import Q7TriSector12
import Q7TriSector13
import Q7TriSector14
import Q7TriSector15
import Q7TriSector16

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem withSizes : ∀ d m n : ℕ, Raw.central d m n →
    Size d m n ∧ Claims Tilt.profit Tilt.tilt d m n := by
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

theorem sizes : ∀ d m n : ℕ, Raw.central d m n → GridFee.Size d m n :=
  fun d m n h ↦ (withSizes d m n h).1

theorem checked : Tests EdenQuad.Tilt.profit EdenQuad.Tilt.tilt :=
  fun d m n h ↦ (withSizes d m n h).2

#check EdenQuad.Tri.checked

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sizes
#print axioms EdenQuad.Tri.checked
