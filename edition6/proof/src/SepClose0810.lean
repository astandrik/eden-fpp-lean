import SepFinish
import TriRawFit0810
import S6Stampk08100
import SepOrk08100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08100 : ∃ rs, Rectangle 8 1 0 false rs :=
  instance_done (d:=8) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk08100.forest)
    (l:=EdenSix.Rk08100.inkL) (r:=EdenSix.Rk08100.inkR)
    (by decide +kernel) Raw.fitted0810 ik08100L ik08100R EdenSix.Rk08100.complete

theorem done0810 : Account 8 1 0 :=
  separate Raw.fitted0810 (by unfold shared; omega) rectk08100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0810
