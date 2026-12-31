import Q7SepFinish
import Q7RawFit0501
import Q7SStampA05010
import Q7SepOr05010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05010 : ∃ rs, Rectangle 5 0 1 false rs :=
  instance_done (d:=5) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R05010.forest)
    (l:=EdenSeven.R05010.inkL) (r:=EdenSeven.R05010.inkR)
    (by decide +kernel) Raw.fitted0501 i05010L i05010R EdenSeven.R05010.complete
theorem done0501 : Account 5 0 1 :=
  separate Raw.fitted0501 (by unfold shared; omega) rect05010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0501
