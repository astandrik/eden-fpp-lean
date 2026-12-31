import Q7SepFinish
import Q7RawFit0622
import Q7SStampA06220
import Q7SepOr06220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06220 : ∃ rs, Rectangle 6 2 2 false rs :=
  instance_done (d:=6) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R06220.forest)
    (l:=EdenSeven.R06220.inkL) (r:=EdenSeven.R06220.inkR)
    (by decide +kernel) Raw.fitted0622 i06220L i06220R EdenSeven.R06220.complete
theorem done0622 : Account 6 2 2 :=
  separate Raw.fitted0622 (by unfold shared; omega) rect06220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0622
