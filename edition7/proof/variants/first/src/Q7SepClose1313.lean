import Q7SepFinish
import Q7RawFit1313
import Q7SStampA13130
import Q7SepOr13130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13130 : ∃ rs, Rectangle 13 1 3 false rs :=
  instance_done (d:=13) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R13130.forest)
    (l:=EdenSeven.R13130.inkL) (r:=EdenSeven.R13130.inkR)
    (by decide +kernel) Raw.fitted1313 i13130L i13130R EdenSeven.R13130.complete
theorem done1313 : Account 13 1 3 :=
  separate Raw.fitted1313 (by unfold shared; omega) rect13130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1313
