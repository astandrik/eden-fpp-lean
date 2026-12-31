import Q7SepFinish
import Q7RawFit0802
import Q7SStampA08020
import Q7SepOr08020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08020 : ∃ rs, Rectangle 8 0 2 false rs :=
  instance_done (d:=8) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R08020.forest)
    (l:=EdenSeven.R08020.inkL) (r:=EdenSeven.R08020.inkR)
    (by decide +kernel) Raw.fitted0802 i08020L i08020R EdenSeven.R08020.complete
theorem done0802 : Account 8 0 2 :=
  separate Raw.fitted0802 (by unfold shared; omega) rect08020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0802
