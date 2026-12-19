import SepFinish
import TriRawFit1100
import S6Stampk11000
import SepOrk11000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11000 : ∃ rs, Rectangle 11 0 0 false rs :=
  instance_done (d:=11) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk11000.forest)
    (l:=EdenSix.Rk11000.inkL) (r:=EdenSix.Rk11000.inkR)
    (by decide +kernel) Raw.fitted1100 ik11000L ik11000R EdenSix.Rk11000.complete

theorem done1100 : Account 11 0 0 :=
  separate Raw.fitted1100 (by unfold shared; omega) rectk11000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1100
