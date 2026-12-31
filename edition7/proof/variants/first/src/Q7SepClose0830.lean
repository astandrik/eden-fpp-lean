import Q7SepFinish
import Q7RawFit0830
import Q7SStampA08300
import Q7SepOr08300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08300 : ∃ rs, Rectangle 8 3 0 false rs :=
  instance_done (d:=8) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R08300.forest)
    (l:=EdenSeven.R08300.inkL) (r:=EdenSeven.R08300.inkR)
    (by decide +kernel) Raw.fitted0830 i08300L i08300R EdenSeven.R08300.complete
theorem done0830 : Account 8 3 0 :=
  separate Raw.fitted0830 (by unfold shared; omega) rect08300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0830
