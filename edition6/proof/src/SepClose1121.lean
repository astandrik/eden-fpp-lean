import SepFinish
import TriRawFit1121
import S6Stampk11210
import SepOrk11210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11210 : ∃ rs, Rectangle 11 2 1 false rs :=
  instance_done (d:=11) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk11210.forest)
    (l:=EdenSix.Rk11210.inkL) (r:=EdenSix.Rk11210.inkR)
    (by decide +kernel) Raw.fitted1121 ik11210L ik11210R EdenSix.Rk11210.complete

theorem done1121 : Account 11 2 1 :=
  separate Raw.fitted1121 (by unfold shared; omega) rectk11210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1121
