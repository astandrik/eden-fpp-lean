import Q7SepFinish
import Q7RawFit1310
import Q7SStampA13100
import Q7SepOr13100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13100 : ∃ rs, Rectangle 13 1 0 false rs :=
  instance_done (d:=13) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R13100.forest)
    (l:=EdenSeven.R13100.inkL) (r:=EdenSeven.R13100.inkR)
    (by decide +kernel) Raw.fitted1310 i13100L i13100R EdenSeven.R13100.complete
theorem done1310 : Account 13 1 0 :=
  separate Raw.fitted1310 (by unfold shared; omega) rect13100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1310
