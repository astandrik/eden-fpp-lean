import SepFinish
import TriRawFit0110
import S6Stampk01100
import SepOrk01100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01100 : ∃ rs, Rectangle 1 1 0 false rs :=
  instance_done (d:=1) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk01100.forest)
    (l:=EdenSix.Rk01100.inkL) (r:=EdenSix.Rk01100.inkR)
    (by decide +kernel) Raw.fitted0110 ik01100L ik01100R EdenSix.Rk01100.complete

theorem done0110 : Account 1 1 0 :=
  separate Raw.fitted0110 (by unfold shared; omega) rectk01100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0110
