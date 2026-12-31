import Q7SepFinish
import Q7RawFit0911
import Q7SStampA09110
import Q7SepOr09110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09110 : ∃ rs, Rectangle 9 1 1 false rs :=
  instance_done (d:=9) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R09110.forest)
    (l:=EdenSeven.R09110.inkL) (r:=EdenSeven.R09110.inkR)
    (by decide +kernel) Raw.fitted0911 i09110L i09110R EdenSeven.R09110.complete
theorem done0911 : Account 9 1 1 :=
  separate Raw.fitted0911 (by unfold shared; omega) rect09110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0911
