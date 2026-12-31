import Q7SepFinish
import Q7RawFit0720
import Q7SStampA07200
import Q7SepOr07200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07200 : ∃ rs, Rectangle 7 2 0 false rs :=
  instance_done (d:=7) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R07200.forest)
    (l:=EdenSeven.R07200.inkL) (r:=EdenSeven.R07200.inkR)
    (by decide +kernel) Raw.fitted0720 i07200L i07200R EdenSeven.R07200.complete
theorem done0720 : Account 7 2 0 :=
  separate Raw.fitted0720 (by unfold shared; omega) rect07200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0720
