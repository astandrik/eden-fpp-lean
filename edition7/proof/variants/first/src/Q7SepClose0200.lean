import Q7SepFinish
import Q7RawFit0200
import Q7SStampA02000
import Q7SepOr02000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02000 : ∃ rs, Rectangle 2 0 0 false rs :=
  instance_done (d:=2) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R02000.forest)
    (l:=EdenSeven.R02000.inkL) (r:=EdenSeven.R02000.inkR)
    (by decide +kernel) Raw.fitted0200 i02000L i02000R EdenSeven.R02000.complete
theorem done0200 : Account 2 0 0 :=
  separate Raw.fitted0200 (by unfold shared; omega) rect02000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0200
