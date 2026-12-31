import Q7SepFinish
import Q7RawFit1322
import Q7SStampA13220
import Q7SepOr13220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13220 : ∃ rs, Rectangle 13 2 2 false rs :=
  instance_done (d:=13) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R13220.forest)
    (l:=EdenSeven.R13220.inkL) (r:=EdenSeven.R13220.inkR)
    (by decide +kernel) Raw.fitted1322 i13220L i13220R EdenSeven.R13220.complete
theorem done1322 : Account 13 2 2 :=
  separate Raw.fitted1322 (by unfold shared; omega) rect13220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1322
