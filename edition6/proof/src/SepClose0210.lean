import SepFinish
import TriRawFit0210
import S6Stampk02100
import SepOrk02100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02100 : ∃ rs, Rectangle 2 1 0 false rs :=
  instance_done (d:=2) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk02100.forest)
    (l:=EdenSix.Rk02100.inkL) (r:=EdenSix.Rk02100.inkR)
    (by decide +kernel) Raw.fitted0210 ik02100L ik02100R EdenSix.Rk02100.complete

theorem done0210 : Account 2 1 0 :=
  separate Raw.fitted0210 (by unfold shared; omega) rectk02100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0210
