import Q7SepFinish
import Q7RawFit1421
import Q7SStampA14210
import Q7SepOr14210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14210 : ∃ rs, Rectangle 14 2 1 false rs :=
  instance_done (d:=14) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R14210.forest)
    (l:=EdenSeven.R14210.inkL) (r:=EdenSeven.R14210.inkR)
    (by decide +kernel) Raw.fitted1421 i14210L i14210R EdenSeven.R14210.complete
theorem done1421 : Account 14 2 1 :=
  separate Raw.fitted1421 (by unfold shared; omega) rect14210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1421
