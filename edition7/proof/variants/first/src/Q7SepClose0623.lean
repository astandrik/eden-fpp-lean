import Q7SepFinish
import Q7RawFit0623
import Q7SStampA06230
import Q7SepOr06230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06230 : ∃ rs, Rectangle 6 2 3 false rs :=
  instance_done (d:=6) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R06230.forest)
    (l:=EdenSeven.R06230.inkL) (r:=EdenSeven.R06230.inkR)
    (by decide +kernel) Raw.fitted0623 i06230L i06230R EdenSeven.R06230.complete
theorem done0623 : Account 6 2 3 :=
  separate Raw.fitted0623 (by unfold shared; omega) rect06230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0623
