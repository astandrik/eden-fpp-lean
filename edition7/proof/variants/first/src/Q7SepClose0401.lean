import Q7SepFinish
import Q7RawFit0401
import Q7SStampA04010
import Q7SepOr04010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04010 : ∃ rs, Rectangle 4 0 1 false rs :=
  instance_done (d:=4) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R04010.forest)
    (l:=EdenSeven.R04010.inkL) (r:=EdenSeven.R04010.inkR)
    (by decide +kernel) Raw.fitted0401 i04010L i04010R EdenSeven.R04010.complete
theorem done0401 : Account 4 0 1 :=
  separate Raw.fitted0401 (by unfold shared; omega) rect04010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0401
