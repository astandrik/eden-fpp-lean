import Q7SepFinish
import Q7RawFit0901
import Q7SStampA09010
import Q7SepOr09010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09010 : ∃ rs, Rectangle 9 0 1 false rs :=
  instance_done (d:=9) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R09010.forest)
    (l:=EdenSeven.R09010.inkL) (r:=EdenSeven.R09010.inkR)
    (by decide +kernel) Raw.fitted0901 i09010L i09010R EdenSeven.R09010.complete
theorem done0901 : Account 9 0 1 :=
  separate Raw.fitted0901 (by unfold shared; omega) rect09010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0901
