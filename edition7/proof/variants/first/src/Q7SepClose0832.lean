import Q7SepFinish
import Q7RawFit0832
import Q7SStampA08320
import Q7SepOr08320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08320 : ∃ rs, Rectangle 8 3 2 false rs :=
  instance_done (d:=8) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R08320.forest)
    (l:=EdenSeven.R08320.inkL) (r:=EdenSeven.R08320.inkR)
    (by decide +kernel) Raw.fitted0832 i08320L i08320R EdenSeven.R08320.complete
theorem done0832 : Account 8 3 2 :=
  separate Raw.fitted0832 (by unfold shared; omega) rect08320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0832
