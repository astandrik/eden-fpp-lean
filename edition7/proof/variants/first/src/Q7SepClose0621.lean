import Q7SepFinish
import Q7RawFit0621
import Q7SStampA06210
import Q7SepOr06210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06210 : ∃ rs, Rectangle 6 2 1 false rs :=
  instance_done (d:=6) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R06210.forest)
    (l:=EdenSeven.R06210.inkL) (r:=EdenSeven.R06210.inkR)
    (by decide +kernel) Raw.fitted0621 i06210L i06210R EdenSeven.R06210.complete
theorem done0621 : Account 6 2 1 :=
  separate Raw.fitted0621 (by unfold shared; omega) rect06210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0621
