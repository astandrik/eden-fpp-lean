import SepFinish
import TriRawFit0212
import S6Stampk02120
import SepOrk02120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02120 : ∃ rs, Rectangle 2 1 2 false rs :=
  instance_done (d:=2) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk02120.forest)
    (l:=EdenSix.Rk02120.inkL) (r:=EdenSix.Rk02120.inkR)
    (by decide +kernel) Raw.fitted0212 ik02120L ik02120R EdenSix.Rk02120.complete

theorem done0212 : Account 2 1 2 :=
  separate Raw.fitted0212 (by unfold shared; omega) rectk02120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0212
