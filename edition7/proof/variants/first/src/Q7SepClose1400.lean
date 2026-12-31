import Q7SepFinish
import Q7RawFit1400
import Q7SStampA14000
import Q7SepOr14000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14000 : ∃ rs, Rectangle 14 0 0 false rs :=
  instance_done (d:=14) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R14000.forest)
    (l:=EdenSeven.R14000.inkL) (r:=EdenSeven.R14000.inkR)
    (by decide +kernel) Raw.fitted1400 i14000L i14000R EdenSeven.R14000.complete
theorem done1400 : Account 14 0 0 :=
  separate Raw.fitted1400 (by unfold shared; omega) rect14000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1400
