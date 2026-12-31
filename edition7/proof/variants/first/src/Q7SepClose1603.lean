import Q7SepFinish
import Q7RawFit1603
import Q7SStampA16030
import Q7SepOr16030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect16030 : ∃ rs, Rectangle 16 0 3 false rs :=
  instance_done (d:=16) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R16030.forest)
    (l:=EdenSeven.R16030.inkL) (r:=EdenSeven.R16030.inkR)
    (by decide +kernel) Raw.fitted1603 i16030L i16030R EdenSeven.R16030.complete
theorem done1603 : Account 16 0 3 :=
  separate Raw.fitted1603 (by unfold shared; omega) rect16030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1603
