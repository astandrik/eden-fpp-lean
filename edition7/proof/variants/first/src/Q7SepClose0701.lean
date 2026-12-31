import Q7SepFinish
import Q7RawFit0701
import Q7SStampA07010
import Q7SepOr07010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07010 : ∃ rs, Rectangle 7 0 1 false rs :=
  instance_done (d:=7) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R07010.forest)
    (l:=EdenSeven.R07010.inkL) (r:=EdenSeven.R07010.inkR)
    (by decide +kernel) Raw.fitted0701 i07010L i07010R EdenSeven.R07010.complete
theorem done0701 : Account 7 0 1 :=
  separate Raw.fitted0701 (by unfold shared; omega) rect07010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0701
