import Q7SepFinish
import Q7RawFit0722
import Q7SStampA07220
import Q7SepOr07220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07220 : ∃ rs, Rectangle 7 2 2 false rs :=
  instance_done (d:=7) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R07220.forest)
    (l:=EdenSeven.R07220.inkL) (r:=EdenSeven.R07220.inkR)
    (by decide +kernel) Raw.fitted0722 i07220L i07220R EdenSeven.R07220.complete
theorem done0722 : Account 7 2 2 :=
  separate Raw.fitted0722 (by unfold shared; omega) rect07220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0722
