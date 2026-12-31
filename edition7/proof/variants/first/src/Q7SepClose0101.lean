import Q7SepFinish
import Q7RawFit0101
import Q7SStampA01010
import Q7SepOr01010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01010 : ∃ rs, Rectangle 1 0 1 false rs :=
  instance_done (d:=1) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R01010.forest)
    (l:=EdenSeven.R01010.inkL) (r:=EdenSeven.R01010.inkR)
    (by decide +kernel) Raw.fitted0101 i01010L i01010R EdenSeven.R01010.complete
theorem done0101 : Account 1 0 1 :=
  separate Raw.fitted0101 (by unfold shared; omega) rect01010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0101
