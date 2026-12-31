import Q7SepFinish
import Q7RawFit0712
import Q7SStampA07120
import Q7SepOr07120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07120 : ∃ rs, Rectangle 7 1 2 false rs :=
  instance_done (d:=7) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R07120.forest)
    (l:=EdenSeven.R07120.inkL) (r:=EdenSeven.R07120.inkR)
    (by decide +kernel) Raw.fitted0712 i07120L i07120R EdenSeven.R07120.complete
theorem done0712 : Account 7 1 2 :=
  separate Raw.fitted0712 (by unfold shared; omega) rect07120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0712
