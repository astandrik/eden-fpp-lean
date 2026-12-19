import SepFinish
import TriRawFit0121
import S6Stampk01210
import SepOrk01210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01210 : ∃ rs, Rectangle 1 2 1 false rs :=
  instance_done (d:=1) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk01210.forest)
    (l:=EdenSix.Rk01210.inkL) (r:=EdenSix.Rk01210.inkR)
    (by decide +kernel) Raw.fitted0121 ik01210L ik01210R EdenSix.Rk01210.complete

theorem done0121 : Account 1 2 1 :=
  separate Raw.fitted0121 (by unfold shared; omega) rectk01210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0121
