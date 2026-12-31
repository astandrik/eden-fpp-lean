import Q7SepFinish
import Q7RawFit1031
import Q7SStampA10310
import Q7SepOr10310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10310 : ∃ rs, Rectangle 10 3 1 false rs :=
  instance_done (d:=10) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R10310.forest)
    (l:=EdenSeven.R10310.inkL) (r:=EdenSeven.R10310.inkR)
    (by decide +kernel) Raw.fitted1031 i10310L i10310R EdenSeven.R10310.complete
theorem done1031 : Account 10 3 1 :=
  separate Raw.fitted1031 (by unfold shared; omega) rect10310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1031
