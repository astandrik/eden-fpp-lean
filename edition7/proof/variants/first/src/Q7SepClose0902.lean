import Q7SepFinish
import Q7RawFit0902
import Q7SStampA09020
import Q7SepOr09020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09020 : ∃ rs, Rectangle 9 0 2 false rs :=
  instance_done (d:=9) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R09020.forest)
    (l:=EdenSeven.R09020.inkL) (r:=EdenSeven.R09020.inkR)
    (by decide +kernel) Raw.fitted0902 i09020L i09020R EdenSeven.R09020.complete
theorem done0902 : Account 9 0 2 :=
  separate Raw.fitted0902 (by unfold shared; omega) rect09020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0902
