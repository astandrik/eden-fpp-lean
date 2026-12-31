import Q7SepFinish
import Q7RawFit0402
import Q7SStampA04020
import Q7SepOr04020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04020 : ∃ rs, Rectangle 4 0 2 false rs :=
  instance_done (d:=4) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R04020.forest)
    (l:=EdenSeven.R04020.inkL) (r:=EdenSeven.R04020.inkR)
    (by decide +kernel) Raw.fitted0402 i04020L i04020R EdenSeven.R04020.complete
theorem done0402 : Account 4 0 2 :=
  separate Raw.fitted0402 (by unfold shared; omega) rect04020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0402
