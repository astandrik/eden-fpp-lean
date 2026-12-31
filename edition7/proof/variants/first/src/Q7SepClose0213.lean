import Q7SepFinish
import Q7RawFit0213
import Q7SStampA02130
import Q7SepOr02130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02130 : ∃ rs, Rectangle 2 1 3 false rs :=
  instance_done (d:=2) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R02130.forest)
    (l:=EdenSeven.R02130.inkL) (r:=EdenSeven.R02130.inkR)
    (by decide +kernel) Raw.fitted0213 i02130L i02130R EdenSeven.R02130.complete
theorem done0213 : Account 2 1 3 :=
  separate Raw.fitted0213 (by unfold shared; omega) rect02130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0213
