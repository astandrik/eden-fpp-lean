import Q7SepFinish
import Q7RawFit0201
import Q7SStampA02010
import Q7SepOr02010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02010 : ∃ rs, Rectangle 2 0 1 false rs :=
  instance_done (d:=2) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R02010.forest)
    (l:=EdenSeven.R02010.inkL) (r:=EdenSeven.R02010.inkR)
    (by decide +kernel) Raw.fitted0201 i02010L i02010R EdenSeven.R02010.complete
theorem done0201 : Account 2 0 1 :=
  separate Raw.fitted0201 (by unfold shared; omega) rect02010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0201
