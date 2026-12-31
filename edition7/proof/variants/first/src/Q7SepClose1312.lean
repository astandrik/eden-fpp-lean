import Q7SepFinish
import Q7RawFit1312
import Q7SStampA13120
import Q7SepOr13120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13120 : ∃ rs, Rectangle 13 1 2 false rs :=
  instance_done (d:=13) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R13120.forest)
    (l:=EdenSeven.R13120.inkL) (r:=EdenSeven.R13120.inkR)
    (by decide +kernel) Raw.fitted1312 i13120L i13120R EdenSeven.R13120.complete
theorem done1312 : Account 13 1 2 :=
  separate Raw.fitted1312 (by unfold shared; omega) rect13120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1312
