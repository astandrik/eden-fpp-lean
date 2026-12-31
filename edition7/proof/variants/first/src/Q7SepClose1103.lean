import Q7SepFinish
import Q7RawFit1103
import Q7SStampA11030
import Q7SepOr11030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11030 : ∃ rs, Rectangle 11 0 3 false rs :=
  instance_done (d:=11) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R11030.forest)
    (l:=EdenSeven.R11030.inkL) (r:=EdenSeven.R11030.inkR)
    (by decide +kernel) Raw.fitted1103 i11030L i11030R EdenSeven.R11030.complete
theorem done1103 : Account 11 0 3 :=
  separate Raw.fitted1103 (by unfold shared; omega) rect11030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1103
