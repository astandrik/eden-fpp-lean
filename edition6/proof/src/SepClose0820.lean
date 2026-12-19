import SepFinish
import TriRawFit0820
import S6Stampk08200
import SepOrk08200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08200 : ∃ rs, Rectangle 8 2 0 false rs :=
  instance_done (d:=8) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk08200.forest)
    (l:=EdenSix.Rk08200.inkL) (r:=EdenSix.Rk08200.inkR)
    (by decide +kernel) Raw.fitted0820 ik08200L ik08200R EdenSix.Rk08200.complete

theorem done0820 : Account 8 2 0 :=
  separate Raw.fitted0820 (by unfold shared; omega) rectk08200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0820
