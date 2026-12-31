import Q7SepFinish
import Q7RawFit1300
import Q7SStampA13000
import Q7SepOr13000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13000 : ∃ rs, Rectangle 13 0 0 false rs :=
  instance_done (d:=13) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R13000.forest)
    (l:=EdenSeven.R13000.inkL) (r:=EdenSeven.R13000.inkR)
    (by decide +kernel) Raw.fitted1300 i13000L i13000R EdenSeven.R13000.complete
theorem done1300 : Account 13 0 0 :=
  separate Raw.fitted1300 (by unfold shared; omega) rect13000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1300
