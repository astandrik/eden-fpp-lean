import Q7SepFinish
import Q7RawFit0102
import Q7SStampA01020
import Q7SepOr01020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01020 : ∃ rs, Rectangle 1 0 2 false rs :=
  instance_done (d:=1) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R01020.forest)
    (l:=EdenSeven.R01020.inkL) (r:=EdenSeven.R01020.inkR)
    (by decide +kernel) Raw.fitted0102 i01020L i01020R EdenSeven.R01020.complete
theorem done0102 : Account 1 0 2 :=
  separate Raw.fitted0102 (by unfold shared; omega) rect01020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0102
