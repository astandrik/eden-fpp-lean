import SepFinish
import TriRawFit1110
import S6Stampk11100
import SepOrk11100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11100 : ∃ rs, Rectangle 11 1 0 false rs :=
  instance_done (d:=11) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk11100.forest)
    (l:=EdenSix.Rk11100.inkL) (r:=EdenSix.Rk11100.inkR)
    (by decide +kernel) Raw.fitted1110 ik11100L ik11100R EdenSix.Rk11100.complete

theorem done1110 : Account 11 1 0 :=
  separate Raw.fitted1110 (by unfold shared; omega) rectk11100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1110
