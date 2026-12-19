import SepFinish
import TriRawFit1122
import S6Stampk11220
import SepOrk11220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11220 : ∃ rs, Rectangle 11 2 2 false rs :=
  instance_done (d:=11) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk11220.forest)
    (l:=EdenSix.Rk11220.inkL) (r:=EdenSix.Rk11220.inkR)
    (by decide +kernel) Raw.fitted1122 ik11220L ik11220R EdenSix.Rk11220.complete

theorem done1122 : Account 11 2 2 :=
  separate Raw.fitted1122 (by unfold shared; omega) rectk11220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1122
