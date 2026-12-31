import Q7SepFinish
import Q7RawFit0912
import Q7SStampA09120
import Q7SepOr09120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09120 : ∃ rs, Rectangle 9 1 2 false rs :=
  instance_done (d:=9) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R09120.forest)
    (l:=EdenSeven.R09120.inkL) (r:=EdenSeven.R09120.inkR)
    (by decide +kernel) Raw.fitted0912 i09120L i09120R EdenSeven.R09120.complete
theorem done0912 : Account 9 1 2 :=
  separate Raw.fitted0912 (by unfold shared; omega) rect09120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0912
