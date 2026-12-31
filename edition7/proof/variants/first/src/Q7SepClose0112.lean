import Q7SepFinish
import Q7RawFit0112
import Q7SStampA01120
import Q7SepOr01120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01120 : ∃ rs, Rectangle 1 1 2 false rs :=
  instance_done (d:=1) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R01120.forest)
    (l:=EdenSeven.R01120.inkL) (r:=EdenSeven.R01120.inkR)
    (by decide +kernel) Raw.fitted0112 i01120L i01120R EdenSeven.R01120.complete
theorem done0112 : Account 1 1 2 :=
  separate Raw.fitted0112 (by unfold shared; omega) rect01120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0112
