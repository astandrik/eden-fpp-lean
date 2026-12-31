import Q7SepFinish
import Q7RawFit1012
import Q7SStampA10120
import Q7SepOr10120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10120 : ∃ rs, Rectangle 10 1 2 false rs :=
  instance_done (d:=10) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R10120.forest)
    (l:=EdenSeven.R10120.inkL) (r:=EdenSeven.R10120.inkR)
    (by decide +kernel) Raw.fitted1012 i10120L i10120R EdenSeven.R10120.complete
theorem done1012 : Account 10 1 2 :=
  separate Raw.fitted1012 (by unfold shared; omega) rect10120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1012
