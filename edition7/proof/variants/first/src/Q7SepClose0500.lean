import Q7SepFinish
import Q7RawFit0500
import Q7SStampA05000
import Q7SepOr05000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05000 : ∃ rs, Rectangle 5 0 0 false rs :=
  instance_done (d:=5) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R05000.forest)
    (l:=EdenSeven.R05000.inkL) (r:=EdenSeven.R05000.inkR)
    (by decide +kernel) Raw.fitted0500 i05000L i05000R EdenSeven.R05000.complete
theorem done0500 : Account 5 0 0 :=
  separate Raw.fitted0500 (by unfold shared; omega) rect05000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0500
