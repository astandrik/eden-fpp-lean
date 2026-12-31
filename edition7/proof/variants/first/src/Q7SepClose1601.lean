import Q7SepFinish
import Q7RawFit1601
import Q7SStamp16010
import Q7SepOr16010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect16010 : ∃ rs, Rectangle 16 0 1 false rs :=
  instance_done (d:=16) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R16010.forest)
    (l:=EdenSeven.R16010.inkL) (r:=EdenSeven.R16010.inkR)
    (by decide +kernel) Raw.fitted1601 i16010L i16010R EdenSeven.R16010.complete
theorem done1601 : Account 16 0 1 :=
  separate Raw.fitted1601 (by unfold shared; omega) rect16010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1601
