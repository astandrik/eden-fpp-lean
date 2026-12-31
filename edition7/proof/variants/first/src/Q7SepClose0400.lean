import Q7SepFinish
import Q7RawFit0400
import Q7SStampA04000
import Q7SepOr04000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04000 : ∃ rs, Rectangle 4 0 0 false rs :=
  instance_done (d:=4) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R04000.forest)
    (l:=EdenSeven.R04000.inkL) (r:=EdenSeven.R04000.inkR)
    (by decide +kernel) Raw.fitted0400 i04000L i04000R EdenSeven.R04000.complete
theorem done0400 : Account 4 0 0 :=
  separate Raw.fitted0400 (by unfold shared; omega) rect04000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0400
