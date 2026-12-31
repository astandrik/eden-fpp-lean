import Q7SepFinish
import Q7RawFit0220
import Q7SStampA02200
import Q7SepOr02200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02200 : ∃ rs, Rectangle 2 2 0 false rs :=
  instance_done (d:=2) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R02200.forest)
    (l:=EdenSeven.R02200.inkL) (r:=EdenSeven.R02200.inkR)
    (by decide +kernel) Raw.fitted0220 i02200L i02200R EdenSeven.R02200.complete
theorem done0220 : Account 2 2 0 :=
  separate Raw.fitted0220 (by unfold shared; omega) rect02200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0220
