import Q7SepFinish
import Q7RawFit1302
import Q7SStampA13020
import Q7SepOr13020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13020 : ∃ rs, Rectangle 13 0 2 false rs :=
  instance_done (d:=13) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R13020.forest)
    (l:=EdenSeven.R13020.inkL) (r:=EdenSeven.R13020.inkR)
    (by decide +kernel) Raw.fitted1302 i13020L i13020R EdenSeven.R13020.complete
theorem done1302 : Account 13 0 2 :=
  separate Raw.fitted1302 (by unfold shared; omega) rect13020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1302
