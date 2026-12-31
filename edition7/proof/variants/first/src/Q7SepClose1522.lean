import Q7SepFinish
import Q7RawFit1522
import Q7SStampA15220
import Q7SepOr15220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15220 : ∃ rs, Rectangle 15 2 2 false rs :=
  instance_done (d:=15) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R15220.forest)
    (l:=EdenSeven.R15220.inkL) (r:=EdenSeven.R15220.inkR)
    (by decide +kernel) Raw.fitted1522 i15220L i15220R EdenSeven.R15220.complete
theorem done1522 : Account 15 2 2 :=
  separate Raw.fitted1522 (by unfold shared; omega) rect15220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1522
