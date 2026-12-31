import Q7SepFinish
import Q7RawFit0002
import Q7SStampA00020
import Q7SepOr00020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00020 : ∃ rs, Rectangle 0 0 2 false rs :=
  instance_done (d:=0) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R00020.forest)
    (l:=EdenSeven.R00020.inkL) (r:=EdenSeven.R00020.inkR)
    (by decide +kernel) Raw.fitted0002 i00020L i00020R EdenSeven.R00020.complete
theorem done0002 : Account 0 0 2 :=
  separate Raw.fitted0002 (by unfold shared; omega) rect00020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0002
