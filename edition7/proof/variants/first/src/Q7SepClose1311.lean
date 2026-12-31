import Q7SepFinish
import Q7RawFit1311
import Q7SStampA13110
import Q7SepOr13110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13110 : ∃ rs, Rectangle 13 1 1 false rs :=
  instance_done (d:=13) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R13110.forest)
    (l:=EdenSeven.R13110.inkL) (r:=EdenSeven.R13110.inkR)
    (by decide +kernel) Raw.fitted1311 i13110L i13110R EdenSeven.R13110.complete
theorem done1311 : Account 13 1 1 :=
  separate Raw.fitted1311 (by unfold shared; omega) rect13110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1311
