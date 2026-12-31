import Q7SepFinish
import Q7RawFit0000
import Q7SStamp00000
import Q7SepOr00000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00000 : ∃ rs, Rectangle 0 0 0 false rs :=
  instance_done (d:=0) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R00000.forest)
    (l:=EdenSeven.R00000.inkL) (r:=EdenSeven.R00000.inkR)
    (by decide +kernel) Raw.fitted0000 i00000L i00000R EdenSeven.R00000.complete
theorem done0000 : Account 0 0 0 :=
  separate Raw.fitted0000 (by unfold shared; omega) rect00000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0000
