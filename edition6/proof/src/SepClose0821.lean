import SepFinish
import TriRawFit0821
import S6Stampk08210
import SepOrk08210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08210 : ∃ rs, Rectangle 8 2 1 false rs :=
  instance_done (d:=8) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk08210.forest)
    (l:=EdenSix.Rk08210.inkL) (r:=EdenSix.Rk08210.inkR)
    (by decide +kernel) Raw.fitted0821 ik08210L ik08210R EdenSix.Rk08210.complete

theorem done0821 : Account 8 2 1 :=
  separate Raw.fitted0821 (by unfold shared; omega) rectk08210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0821
