import Q7SepFinish
import Q7RawFit1332
import Q7SStampA13320
import Q7SepOr13320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13320 : ∃ rs, Rectangle 13 3 2 false rs :=
  instance_done (d:=13) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R13320.forest)
    (l:=EdenSeven.R13320.inkL) (r:=EdenSeven.R13320.inkR)
    (by decide +kernel) Raw.fitted1332 i13320L i13320R EdenSeven.R13320.complete
theorem done1332 : Account 13 3 2 :=
  separate Raw.fitted1332 (by unfold shared; omega) rect13320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1332
