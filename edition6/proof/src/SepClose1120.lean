import SepFinish
import TriRawFit1120
import S6Stampk11200
import SepOrk11200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11200 : ∃ rs, Rectangle 11 2 0 false rs :=
  instance_done (d:=11) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk11200.forest)
    (l:=EdenSix.Rk11200.inkL) (r:=EdenSix.Rk11200.inkR)
    (by decide +kernel) Raw.fitted1120 ik11200L ik11200R EdenSix.Rk11200.complete

theorem done1120 : Account 11 2 0 :=
  separate Raw.fitted1120 (by unfold shared; omega) rectk11200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1120
