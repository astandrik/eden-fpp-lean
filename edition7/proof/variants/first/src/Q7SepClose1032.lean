import Q7SepFinish
import Q7RawFit1032
import Q7SStampA10320
import Q7SepOr10320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10320 : ∃ rs, Rectangle 10 3 2 false rs :=
  instance_done (d:=10) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R10320.forest)
    (l:=EdenSeven.R10320.inkL) (r:=EdenSeven.R10320.inkR)
    (by decide +kernel) Raw.fitted1032 i10320L i10320R EdenSeven.R10320.complete
theorem done1032 : Account 10 3 2 :=
  separate Raw.fitted1032 (by unfold shared; omega) rect10320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1032
