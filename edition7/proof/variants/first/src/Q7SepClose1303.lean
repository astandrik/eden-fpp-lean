import Q7SepFinish
import Q7RawFit1303
import Q7SStampA13030
import Q7SepOr13030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13030 : ∃ rs, Rectangle 13 0 3 false rs :=
  instance_done (d:=13) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R13030.forest)
    (l:=EdenSeven.R13030.inkL) (r:=EdenSeven.R13030.inkR)
    (by decide +kernel) Raw.fitted1303 i13030L i13030R EdenSeven.R13030.complete
theorem done1303 : Account 13 0 3 :=
  separate Raw.fitted1303 (by unfold shared; omega) rect13030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1303
