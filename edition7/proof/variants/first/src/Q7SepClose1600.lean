import Q7SepFinish
import Q7RawFit1600
import Q7SStampA16000
import Q7SepOr16000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect16000 : ∃ rs, Rectangle 16 0 0 false rs :=
  instance_done (d:=16) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R16000.forest)
    (l:=EdenSeven.R16000.inkL) (r:=EdenSeven.R16000.inkR)
    (by decide +kernel) Raw.fitted1600 i16000L i16000R EdenSeven.R16000.complete
theorem done1600 : Account 16 0 0 :=
  separate Raw.fitted1600 (by unfold shared; omega) rect16000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1600
