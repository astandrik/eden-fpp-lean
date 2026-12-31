import Q7SepFinish
import Q7RawFit0001
import Q7SStampA00010
import Q7SepOr00010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00010 : ∃ rs, Rectangle 0 0 1 false rs :=
  instance_done (d:=0) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R00010.forest)
    (l:=EdenSeven.R00010.inkL) (r:=EdenSeven.R00010.inkR)
    (by decide +kernel) Raw.fitted0001 i00010L i00010R EdenSeven.R00010.complete
theorem done0001 : Account 0 0 1 :=
  separate Raw.fitted0001 (by unfold shared; omega) rect00010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0001
