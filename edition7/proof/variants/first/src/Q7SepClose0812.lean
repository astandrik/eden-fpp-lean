import Q7SepFinish
import Q7RawFit0812
import Q7SStampA08120
import Q7SepOr08120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08120 : ∃ rs, Rectangle 8 1 2 false rs :=
  instance_done (d:=8) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R08120.forest)
    (l:=EdenSeven.R08120.inkL) (r:=EdenSeven.R08120.inkR)
    (by decide +kernel) Raw.fitted0812 i08120L i08120R EdenSeven.R08120.complete
theorem done0812 : Account 8 1 2 :=
  separate Raw.fitted0812 (by unfold shared; omega) rect08120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0812
