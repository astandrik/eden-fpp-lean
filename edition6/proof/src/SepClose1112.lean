import SepFinish
import TriRawFit1112
import S6Stampk11120
import SepOrk11120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11120 : ∃ rs, Rectangle 11 1 2 false rs :=
  instance_done (d:=11) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk11120.forest)
    (l:=EdenSix.Rk11120.inkL) (r:=EdenSix.Rk11120.inkR)
    (by decide +kernel) Raw.fitted1112 ik11120L ik11120R EdenSix.Rk11120.complete

theorem done1112 : Account 11 1 2 :=
  separate Raw.fitted1112 (by unfold shared; omega) rectk11120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1112
