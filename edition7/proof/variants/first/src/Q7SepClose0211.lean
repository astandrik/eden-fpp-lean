import Q7SepFinish
import Q7RawFit0211
import Q7SStampA02110
import Q7SepOr02110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02110 : ∃ rs, Rectangle 2 1 1 false rs :=
  instance_done (d:=2) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R02110.forest)
    (l:=EdenSeven.R02110.inkL) (r:=EdenSeven.R02110.inkR)
    (by decide +kernel) Raw.fitted0211 i02110L i02110R EdenSeven.R02110.complete
theorem done0211 : Account 2 1 1 :=
  separate Raw.fitted0211 (by unfold shared; omega) rect02110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0211
