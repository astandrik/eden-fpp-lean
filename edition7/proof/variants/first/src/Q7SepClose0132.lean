import Q7SepFinish
import Q7RawFit0132
import Q7SStampA01320
import Q7SepOr01320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01320 : ∃ rs, Rectangle 1 3 2 false rs :=
  instance_done (d:=1) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R01320.forest)
    (l:=EdenSeven.R01320.inkL) (r:=EdenSeven.R01320.inkR)
    (by decide +kernel) Raw.fitted0132 i01320L i01320R EdenSeven.R01320.complete
theorem done0132 : Account 1 3 2 :=
  separate Raw.fitted0132 (by unfold shared; omega) rect01320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0132
