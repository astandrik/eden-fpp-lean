import Q7SepFinish
import Q7RawFit0800
import Q7SStampA08000
import Q7SepOr08000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08000 : ∃ rs, Rectangle 8 0 0 false rs :=
  instance_done (d:=8) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R08000.forest)
    (l:=EdenSeven.R08000.inkL) (r:=EdenSeven.R08000.inkR)
    (by decide +kernel) Raw.fitted0800 i08000L i08000R EdenSeven.R08000.complete
theorem done0800 : Account 8 0 0 :=
  separate Raw.fitted0800 (by unfold shared; omega) rect08000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0800
