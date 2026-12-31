import Q7SepFinish
import Q7RawFit0920
import Q7SStampA09200
import Q7SepOr09200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09200 : ∃ rs, Rectangle 9 2 0 false rs :=
  instance_done (d:=9) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R09200.forest)
    (l:=EdenSeven.R09200.inkL) (r:=EdenSeven.R09200.inkR)
    (by decide +kernel) Raw.fitted0920 i09200L i09200R EdenSeven.R09200.complete
theorem done0920 : Account 9 2 0 :=
  separate Raw.fitted0920 (by unfold shared; omega) rect09200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0920
