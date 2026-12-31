import Q7SepFinish
import Q7RawFit1402
import Q7SStampA14020
import Q7SepOr14020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14020 : ∃ rs, Rectangle 14 0 2 false rs :=
  instance_done (d:=14) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R14020.forest)
    (l:=EdenSeven.R14020.inkL) (r:=EdenSeven.R14020.inkR)
    (by decide +kernel) Raw.fitted1402 i14020L i14020R EdenSeven.R14020.complete
theorem done1402 : Account 14 0 2 :=
  separate Raw.fitted1402 (by unfold shared; omega) rect14020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1402
