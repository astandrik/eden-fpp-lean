import Q7SepFinish
import Q7RawFit0700
import Q7SStampA07000
import Q7SepOr07000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07000 : ∃ rs, Rectangle 7 0 0 false rs :=
  instance_done (d:=7) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R07000.forest)
    (l:=EdenSeven.R07000.inkL) (r:=EdenSeven.R07000.inkR)
    (by decide +kernel) Raw.fitted0700 i07000L i07000R EdenSeven.R07000.complete
theorem done0700 : Account 7 0 0 :=
  separate Raw.fitted0700 (by unfold shared; omega) rect07000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0700
