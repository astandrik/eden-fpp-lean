import Q7SepFinish
import Q7RawFit0903
import Q7SStampA09030
import Q7SepOr09030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09030 : ∃ rs, Rectangle 9 0 3 false rs :=
  instance_done (d:=9) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R09030.forest)
    (l:=EdenSeven.R09030.inkL) (r:=EdenSeven.R09030.inkR)
    (by decide +kernel) Raw.fitted0903 i09030L i09030R EdenSeven.R09030.complete
theorem done0903 : Account 9 0 3 :=
  separate Raw.fitted0903 (by unfold shared; omega) rect09030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0903
