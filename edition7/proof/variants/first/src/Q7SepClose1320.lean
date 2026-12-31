import Q7SepFinish
import Q7RawFit1320
import Q7SStampA13200
import Q7SepOr13200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13200 : ∃ rs, Rectangle 13 2 0 false rs :=
  instance_done (d:=13) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R13200.forest)
    (l:=EdenSeven.R13200.inkL) (r:=EdenSeven.R13200.inkR)
    (by decide +kernel) Raw.fitted1320 i13200L i13200R EdenSeven.R13200.complete
theorem done1320 : Account 13 2 0 :=
  separate Raw.fitted1320 (by unfold shared; omega) rect13200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1320
