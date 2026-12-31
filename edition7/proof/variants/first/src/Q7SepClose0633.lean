import Q7SepFinish
import Q7RawFit0633
import Q7SStampA06330
import Q7SepOr06330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06330 : ∃ rs, Rectangle 6 3 3 false rs :=
  instance_done (d:=6) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R06330.forest)
    (l:=EdenSeven.R06330.inkL) (r:=EdenSeven.R06330.inkR)
    (by decide +kernel) Raw.fitted0633 i06330L i06330R EdenSeven.R06330.complete
theorem done0633 : Account 6 3 3 :=
  separate Raw.fitted0633 (by unfold shared; omega) rect06330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0633
