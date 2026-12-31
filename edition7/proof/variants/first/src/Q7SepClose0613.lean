import Q7SepFinish
import Q7RawFit0613
import Q7SStampA06130
import Q7SepOr06130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06130 : ∃ rs, Rectangle 6 1 3 false rs :=
  instance_done (d:=6) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R06130.forest)
    (l:=EdenSeven.R06130.inkL) (r:=EdenSeven.R06130.inkR)
    (by decide +kernel) Raw.fitted0613 i06130L i06130R EdenSeven.R06130.complete
theorem done0613 : Account 6 1 3 :=
  separate Raw.fitted0613 (by unfold shared; omega) rect06130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0613
