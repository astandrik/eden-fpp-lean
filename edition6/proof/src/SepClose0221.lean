import SepFinish
import TriRawFit0221
import S6Stampk02210
import SepOrk02210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02210 : ∃ rs, Rectangle 2 2 1 false rs :=
  instance_done (d:=2) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk02210.forest)
    (l:=EdenSix.Rk02210.inkL) (r:=EdenSix.Rk02210.inkR)
    (by decide +kernel) Raw.fitted0221 ik02210L ik02210R EdenSix.Rk02210.complete

theorem done0221 : Account 2 2 1 :=
  separate Raw.fitted0221 (by unfold shared; omega) rectk02210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0221
