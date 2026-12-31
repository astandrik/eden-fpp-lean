import Q7SepFinish
import Q7RawFit0600
import Q7SStampA06000
import Q7SepOr06000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06000 : ∃ rs, Rectangle 6 0 0 false rs :=
  instance_done (d:=6) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R06000.forest)
    (l:=EdenSeven.R06000.inkL) (r:=EdenSeven.R06000.inkR)
    (by decide +kernel) Raw.fitted0600 i06000L i06000R EdenSeven.R06000.complete
theorem done0600 : Account 6 0 0 :=
  separate Raw.fitted0600 (by unfold shared; omega) rect06000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0600
