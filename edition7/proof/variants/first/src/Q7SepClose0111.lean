import Q7SepFinish
import Q7RawFit0111
import Q7SStampA01110
import Q7SepOr01110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01110 : ∃ rs, Rectangle 1 1 1 false rs :=
  instance_done (d:=1) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R01110.forest)
    (l:=EdenSeven.R01110.inkL) (r:=EdenSeven.R01110.inkR)
    (by decide +kernel) Raw.fitted0111 i01110L i01110R EdenSeven.R01110.complete
theorem done0111 : Account 1 1 1 :=
  separate Raw.fitted0111 (by unfold shared; omega) rect01110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0111
