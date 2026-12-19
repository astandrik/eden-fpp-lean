import SepFinish
import TriRawFit0822
import S6Stampk08220
import SepOrk08220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08220 : ∃ rs, Rectangle 8 2 2 false rs :=
  instance_done (d:=8) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk08220.forest)
    (l:=EdenSix.Rk08220.inkL) (r:=EdenSix.Rk08220.inkR)
    (by decide +kernel) Raw.fitted0822 ik08220L ik08220R EdenSix.Rk08220.complete

theorem done0822 : Account 8 2 2 :=
  separate Raw.fitted0822 (by unfold shared; omega) rectk08220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0822
