import Q7SepFinish
import Q7RawFit1430
import Q7SStampA14300
import Q7SepOr14300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14300 : ∃ rs, Rectangle 14 3 0 false rs :=
  instance_done (d:=14) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R14300.forest)
    (l:=EdenSeven.R14300.inkL) (r:=EdenSeven.R14300.inkR)
    (by decide +kernel) Raw.fitted1430 i14300L i14300R EdenSeven.R14300.complete
theorem done1430 : Account 14 3 0 :=
  separate Raw.fitted1430 (by unfold shared; omega) rect14300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1430
