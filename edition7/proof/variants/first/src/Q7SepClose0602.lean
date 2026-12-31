import Q7SepFinish
import Q7RawFit0602
import Q7SStampA06020
import Q7SepOr06020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06020 : ∃ rs, Rectangle 6 0 2 false rs :=
  instance_done (d:=6) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R06020.forest)
    (l:=EdenSeven.R06020.inkL) (r:=EdenSeven.R06020.inkR)
    (by decide +kernel) Raw.fitted0602 i06020L i06020R EdenSeven.R06020.complete
theorem done0602 : Account 6 0 2 :=
  separate Raw.fitted0602 (by unfold shared; omega) rect06020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0602
