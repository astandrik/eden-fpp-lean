import Q7SepFinish
import Q7RawFit1010
import Q7SStampA10100
import Q7SepOr10100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10100 : ∃ rs, Rectangle 10 1 0 false rs :=
  instance_done (d:=10) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R10100.forest)
    (l:=EdenSeven.R10100.inkL) (r:=EdenSeven.R10100.inkR)
    (by decide +kernel) Raw.fitted1010 i10100L i10100R EdenSeven.R10100.complete
theorem done1010 : Account 10 1 0 :=
  separate Raw.fitted1010 (by unfold shared; omega) rect10100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1010
