import Q7SepFinish
import Q7RawFit1101
import Q7SStampA11010
import Q7SepOr11010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11010 : ∃ rs, Rectangle 11 0 1 false rs :=
  instance_done (d:=11) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R11010.forest)
    (l:=EdenSeven.R11010.inkL) (r:=EdenSeven.R11010.inkR)
    (by decide +kernel) Raw.fitted1101 i11010L i11010R EdenSeven.R11010.complete
theorem done1101 : Account 11 0 1 :=
  separate Raw.fitted1101 (by unfold shared; omega) rect11010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1101
