import Q7SepFinish
import Q7RawFit1602
import Q7SStampA16020
import Q7SepOr16020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect16020 : ∃ rs, Rectangle 16 0 2 false rs :=
  instance_done (d:=16) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R16020.forest)
    (l:=EdenSeven.R16020.inkL) (r:=EdenSeven.R16020.inkR)
    (by decide +kernel) Raw.fitted1602 i16020L i16020R EdenSeven.R16020.complete
theorem done1602 : Account 16 0 2 :=
  separate Raw.fitted1602 (by unfold shared; omega) rect16020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1602
