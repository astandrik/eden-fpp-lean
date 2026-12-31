import Q7SepFinish
import Q7RawFit0632
import Q7SStampA06320
import Q7SepOr06320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06320 : ∃ rs, Rectangle 6 3 2 false rs :=
  instance_done (d:=6) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R06320.forest)
    (l:=EdenSeven.R06320.inkL) (r:=EdenSeven.R06320.inkR)
    (by decide +kernel) Raw.fitted0632 i06320L i06320R EdenSeven.R06320.complete
theorem done0632 : Account 6 3 2 :=
  separate Raw.fitted0632 (by unfold shared; omega) rect06320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0632
