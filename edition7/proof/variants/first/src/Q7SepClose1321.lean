import Q7SepFinish
import Q7RawFit1321
import Q7SStampA13210
import Q7SepOr13210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13210 : ∃ rs, Rectangle 13 2 1 false rs :=
  instance_done (d:=13) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R13210.forest)
    (l:=EdenSeven.R13210.inkL) (r:=EdenSeven.R13210.inkR)
    (by decide +kernel) Raw.fitted1321 i13210L i13210R EdenSeven.R13210.complete
theorem done1321 : Account 13 2 1 :=
  separate Raw.fitted1321 (by unfold shared; omega) rect13210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1321
