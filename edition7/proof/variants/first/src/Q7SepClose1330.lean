import Q7SepFinish
import Q7RawFit1330
import Q7SStampA13300
import Q7SepOr13300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13300 : ∃ rs, Rectangle 13 3 0 false rs :=
  instance_done (d:=13) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R13300.forest)
    (l:=EdenSeven.R13300.inkL) (r:=EdenSeven.R13300.inkR)
    (by decide +kernel) Raw.fitted1330 i13300L i13300R EdenSeven.R13300.complete
theorem done1330 : Account 13 3 0 :=
  separate Raw.fitted1330 (by unfold shared; omega) rect13300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1330
