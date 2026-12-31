import Q7SepFinish
import Q7RawFit0710
import Q7SStampA07100
import Q7SepOr07100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07100 : ∃ rs, Rectangle 7 1 0 false rs :=
  instance_done (d:=7) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R07100.forest)
    (l:=EdenSeven.R07100.inkL) (r:=EdenSeven.R07100.inkR)
    (by decide +kernel) Raw.fitted0710 i07100L i07100R EdenSeven.R07100.complete
theorem done0710 : Account 7 1 0 :=
  separate Raw.fitted0710 (by unfold shared; omega) rect07100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0710
