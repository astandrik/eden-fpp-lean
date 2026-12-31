import Q7SepFinish
import Q7RawFit0631
import Q7SStampA06310
import Q7SepOr06310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06310 : ∃ rs, Rectangle 6 3 1 false rs :=
  instance_done (d:=6) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R06310.forest)
    (l:=EdenSeven.R06310.inkL) (r:=EdenSeven.R06310.inkR)
    (by decide +kernel) Raw.fitted0631 i06310L i06310R EdenSeven.R06310.complete
theorem done0631 : Account 6 3 1 :=
  separate Raw.fitted0631 (by unfold shared; omega) rect06310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0631
