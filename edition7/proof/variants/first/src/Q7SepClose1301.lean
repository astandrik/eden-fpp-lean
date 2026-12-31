import Q7SepFinish
import Q7RawFit1301
import Q7SStampA13010
import Q7SepOr13010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13010 : ∃ rs, Rectangle 13 0 1 false rs :=
  instance_done (d:=13) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R13010.forest)
    (l:=EdenSeven.R13010.inkL) (r:=EdenSeven.R13010.inkR)
    (by decide +kernel) Raw.fitted1301 i13010L i13010R EdenSeven.R13010.complete
theorem done1301 : Account 13 0 1 :=
  separate Raw.fitted1301 (by unfold shared; omega) rect13010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1301
