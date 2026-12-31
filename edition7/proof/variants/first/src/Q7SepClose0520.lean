import Q7SepFinish
import Q7RawFit0520
import Q7SStampA05200
import Q7SepOr05200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05200 : ∃ rs, Rectangle 5 2 0 false rs :=
  instance_done (d:=5) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R05200.forest)
    (l:=EdenSeven.R05200.inkL) (r:=EdenSeven.R05200.inkR)
    (by decide +kernel) Raw.fitted0520 i05200L i05200R EdenSeven.R05200.complete
theorem done0520 : Account 5 2 0 :=
  separate Raw.fitted0520 (by unfold shared; omega) rect05200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0520
