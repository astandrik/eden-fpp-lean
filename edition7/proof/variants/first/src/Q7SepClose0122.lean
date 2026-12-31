import Q7SepFinish
import Q7RawFit0122
import Q7SStampA01220
import Q7SepOr01220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01220 : ∃ rs, Rectangle 1 2 2 false rs :=
  instance_done (d:=1) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R01220.forest)
    (l:=EdenSeven.R01220.inkL) (r:=EdenSeven.R01220.inkR)
    (by decide +kernel) Raw.fitted0122 i01220L i01220R EdenSeven.R01220.complete
theorem done0122 : Account 1 2 2 :=
  separate Raw.fitted0122 (by unfold shared; omega) rect01220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0122
