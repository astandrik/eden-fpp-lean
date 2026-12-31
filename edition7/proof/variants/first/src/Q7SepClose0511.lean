import Q7SepFinish
import Q7RawFit0511
import Q7SStampA05110
import Q7SepOr05110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05110 : ∃ rs, Rectangle 5 1 1 false rs :=
  instance_done (d:=5) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R05110.forest)
    (l:=EdenSeven.R05110.inkL) (r:=EdenSeven.R05110.inkR)
    (by decide +kernel) Raw.fitted0511 i05110L i05110R EdenSeven.R05110.complete
theorem done0511 : Account 5 1 1 :=
  separate Raw.fitted0511 (by unfold shared; omega) rect05110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0511
