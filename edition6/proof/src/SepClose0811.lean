import SepFinish
import TriRawFit0811
import S6Stampk08110
import SepOrk08110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08110 : ∃ rs, Rectangle 8 1 1 false rs :=
  instance_done (d:=8) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk08110.forest)
    (l:=EdenSix.Rk08110.inkL) (r:=EdenSix.Rk08110.inkR)
    (by decide +kernel) Raw.fitted0811 ik08110L ik08110R EdenSix.Rk08110.complete

theorem done0811 : Account 8 1 1 :=
  separate Raw.fitted0811 (by unfold shared; omega) rectk08110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0811
