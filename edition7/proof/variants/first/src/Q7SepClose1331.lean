import Q7SepFinish
import Q7RawFit1331
import Q7SStampA13310
import Q7SepOr13310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13310 : ∃ rs, Rectangle 13 3 1 false rs :=
  instance_done (d:=13) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R13310.forest)
    (l:=EdenSeven.R13310.inkL) (r:=EdenSeven.R13310.inkR)
    (by decide +kernel) Raw.fitted1331 i13310L i13310R EdenSeven.R13310.complete
theorem done1331 : Account 13 3 1 :=
  separate Raw.fitted1331 (by unfold shared; omega) rect13310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1331
