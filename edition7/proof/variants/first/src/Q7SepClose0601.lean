import Q7SepFinish
import Q7RawFit0601
import Q7SStampA06010
import Q7SepOr06010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06010 : ∃ rs, Rectangle 6 0 1 false rs :=
  instance_done (d:=6) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R06010.forest)
    (l:=EdenSeven.R06010.inkL) (r:=EdenSeven.R06010.inkR)
    (by decide +kernel) Raw.fitted0601 i06010L i06010R EdenSeven.R06010.complete
theorem done0601 : Account 6 0 1 :=
  separate Raw.fitted0601 (by unfold shared; omega) rect06010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0601
