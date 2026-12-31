import Q7SepFinish
import Q7RawFit0910
import Q7SStampA09100
import Q7SepOr09100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09100 : ∃ rs, Rectangle 9 1 0 false rs :=
  instance_done (d:=9) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R09100.forest)
    (l:=EdenSeven.R09100.inkL) (r:=EdenSeven.R09100.inkR)
    (by decide +kernel) Raw.fitted0910 i09100L i09100R EdenSeven.R09100.complete
theorem done0910 : Account 9 1 0 :=
  separate Raw.fitted0910 (by unfold shared; omega) rect09100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0910
