import Q7SepFinish
import Q7RawFit1502
import Q7SStampA15020
import Q7SepOr15020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15020 : ∃ rs, Rectangle 15 0 2 false rs :=
  instance_done (d:=15) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R15020.forest)
    (l:=EdenSeven.R15020.inkL) (r:=EdenSeven.R15020.inkR)
    (by decide +kernel) Raw.fitted1502 i15020L i15020R EdenSeven.R15020.complete
theorem done1502 : Account 15 0 2 :=
  separate Raw.fitted1502 (by unfold shared; omega) rect15020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1502
