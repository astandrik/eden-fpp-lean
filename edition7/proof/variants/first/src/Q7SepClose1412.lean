import Q7SepFinish
import Q7RawFit1412
import Q7SStampA14120
import Q7SepOr14120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14120 : ∃ rs, Rectangle 14 1 2 false rs :=
  instance_done (d:=14) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R14120.forest)
    (l:=EdenSeven.R14120.inkL) (r:=EdenSeven.R14120.inkR)
    (by decide +kernel) Raw.fitted1412 i14120L i14120R EdenSeven.R14120.complete
theorem done1412 : Account 14 1 2 :=
  separate Raw.fitted1412 (by unfold shared; omega) rect14120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1412
