import Q7SepFinish
import Q7RawFit0502
import Q7SStampA05020
import Q7SepOr05020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05020 : ∃ rs, Rectangle 5 0 2 false rs :=
  instance_done (d:=5) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R05020.forest)
    (l:=EdenSeven.R05020.inkL) (r:=EdenSeven.R05020.inkR)
    (by decide +kernel) Raw.fitted0502 i05020L i05020R EdenSeven.R05020.complete
theorem done0502 : Account 5 0 2 :=
  separate Raw.fitted0502 (by unfold shared; omega) rect05020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0502
