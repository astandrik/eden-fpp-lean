import Q7SepFinish
import Q7RawFit0702
import Q7SStampA07020
import Q7SepOr07020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07020 : ∃ rs, Rectangle 7 0 2 false rs :=
  instance_done (d:=7) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R07020.forest)
    (l:=EdenSeven.R07020.inkL) (r:=EdenSeven.R07020.inkR)
    (by decide +kernel) Raw.fitted0702 i07020L i07020R EdenSeven.R07020.complete
theorem done0702 : Account 7 0 2 :=
  separate Raw.fitted0702 (by unfold shared; omega) rect07020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0702
