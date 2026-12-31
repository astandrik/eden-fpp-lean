import Q7SepFinish
import Q7RawFit0900
import Q7SStampA09000
import Q7SepOr09000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09000 : ∃ rs, Rectangle 9 0 0 false rs :=
  instance_done (d:=9) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R09000.forest)
    (l:=EdenSeven.R09000.inkL) (r:=EdenSeven.R09000.inkR)
    (by decide +kernel) Raw.fitted0900 i09000L i09000R EdenSeven.R09000.complete
theorem done0900 : Account 9 0 0 :=
  separate Raw.fitted0900 (by unfold shared; omega) rect09000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0900
