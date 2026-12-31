import Q7SepFinish
import Q7RawFit0100
import Q7SStampA01000
import Q7SepOr01000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01000 : ∃ rs, Rectangle 1 0 0 false rs :=
  instance_done (d:=1) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R01000.forest)
    (l:=EdenSeven.R01000.inkL) (r:=EdenSeven.R01000.inkR)
    (by decide +kernel) Raw.fitted0100 i01000L i01000R EdenSeven.R01000.complete
theorem done0100 : Account 1 0 0 :=
  separate Raw.fitted0100 (by unfold shared; omega) rect01000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0100
