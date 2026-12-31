import Q7SepFinish
import Q7RawFit0522
import Q7SStampA05220
import Q7SepOr05220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05220 : ∃ rs, Rectangle 5 2 2 false rs :=
  instance_done (d:=5) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R05220.forest)
    (l:=EdenSeven.R05220.inkL) (r:=EdenSeven.R05220.inkR)
    (by decide +kernel) Raw.fitted0522 i05220L i05220R EdenSeven.R05220.complete
theorem done0522 : Account 5 2 2 :=
  separate Raw.fitted0522 (by unfold shared; omega) rect05220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0522
