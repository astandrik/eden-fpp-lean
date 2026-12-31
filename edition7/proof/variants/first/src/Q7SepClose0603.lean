import Q7SepFinish
import Q7RawFit0603
import Q7SStampA06030
import Q7SepOr06030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06030 : ∃ rs, Rectangle 6 0 3 false rs :=
  instance_done (d:=6) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R06030.forest)
    (l:=EdenSeven.R06030.inkL) (r:=EdenSeven.R06030.inkR)
    (by decide +kernel) Raw.fitted0603 i06030L i06030R EdenSeven.R06030.complete
theorem done0603 : Account 6 0 3 :=
  separate Raw.fitted0603 (by unfold shared; omega) rect06030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0603
