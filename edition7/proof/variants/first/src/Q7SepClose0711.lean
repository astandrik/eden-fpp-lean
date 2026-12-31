import Q7SepFinish
import Q7RawFit0711
import Q7SStampA07110
import Q7SepOr07110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07110 : ∃ rs, Rectangle 7 1 1 false rs :=
  instance_done (d:=7) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R07110.forest)
    (l:=EdenSeven.R07110.inkL) (r:=EdenSeven.R07110.inkR)
    (by decide +kernel) Raw.fitted0711 i07110L i07110R EdenSeven.R07110.complete
theorem done0711 : Account 7 1 1 :=
  separate Raw.fitted0711 (by unfold shared; omega) rect07110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0711
