import Q7SepFinish
import Q7RawFit0212
import Q7SStampA02120
import Q7SepOr02120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02120 : ∃ rs, Rectangle 2 1 2 false rs :=
  instance_done (d:=2) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R02120.forest)
    (l:=EdenSeven.R02120.inkL) (r:=EdenSeven.R02120.inkR)
    (by decide +kernel) Raw.fitted0212 i02120L i02120R EdenSeven.R02120.complete
theorem done0212 : Account 2 1 2 :=
  separate Raw.fitted0212 (by unfold shared; omega) rect02120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0212
