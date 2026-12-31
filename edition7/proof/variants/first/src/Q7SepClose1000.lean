import Q7SepFinish
import Q7RawFit1000
import Q7SStampA10000
import Q7SepOr10000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10000 : ∃ rs, Rectangle 10 0 0 false rs :=
  instance_done (d:=10) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R10000.forest)
    (l:=EdenSeven.R10000.inkL) (r:=EdenSeven.R10000.inkR)
    (by decide +kernel) Raw.fitted1000 i10000L i10000R EdenSeven.R10000.complete
theorem done1000 : Account 10 0 0 :=
  separate Raw.fitted1000 (by unfold shared; omega) rect10000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1000
