import Q7SepFinish
import Q7RawFit1323
import Q7SStampA13230
import Q7SepOr13230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13230 : ∃ rs, Rectangle 13 2 3 false rs :=
  instance_done (d:=13) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R13230.forest)
    (l:=EdenSeven.R13230.inkL) (r:=EdenSeven.R13230.inkR)
    (by decide +kernel) Raw.fitted1323 i13230L i13230R EdenSeven.R13230.complete
theorem done1323 : Account 13 2 3 :=
  separate Raw.fitted1323 (by unfold shared; omega) rect13230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1323
