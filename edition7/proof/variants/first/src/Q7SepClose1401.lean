import Q7SepFinish
import Q7RawFit1401
import Q7SStampA14010
import Q7SepOr14010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14010 : ∃ rs, Rectangle 14 0 1 false rs :=
  instance_done (d:=14) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R14010.forest)
    (l:=EdenSeven.R14010.inkL) (r:=EdenSeven.R14010.inkR)
    (by decide +kernel) Raw.fitted1401 i14010L i14010R EdenSeven.R14010.complete
theorem done1401 : Account 14 0 1 :=
  separate Raw.fitted1401 (by unfold shared; omega) rect14010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1401
