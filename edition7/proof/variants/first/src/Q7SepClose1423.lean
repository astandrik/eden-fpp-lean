import Q7SepFinish
import Q7RawFit1423
import Q7SStampA14230
import Q7SepOr14230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14230 : ∃ rs, Rectangle 14 2 3 false rs :=
  instance_done (d:=14) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R14230.forest)
    (l:=EdenSeven.R14230.inkL) (r:=EdenSeven.R14230.inkR)
    (by decide +kernel) Raw.fitted1423 i14230L i14230R EdenSeven.R14230.complete
theorem done1423 : Account 14 2 3 :=
  separate Raw.fitted1423 (by unfold shared; omega) rect14230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1423
