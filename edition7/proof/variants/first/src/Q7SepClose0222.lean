import Q7SepFinish
import Q7RawFit0222
import Q7SStampA02220
import Q7SepOr02220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02220 : ∃ rs, Rectangle 2 2 2 false rs :=
  instance_done (d:=2) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R02220.forest)
    (l:=EdenSeven.R02220.inkL) (r:=EdenSeven.R02220.inkR)
    (by decide +kernel) Raw.fitted0222 i02220L i02220R EdenSeven.R02220.complete
theorem done0222 : Account 2 2 2 :=
  separate Raw.fitted0222 (by unfold shared; omega) rect02220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0222
