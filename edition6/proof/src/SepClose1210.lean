import SepFinish
import TriRawFit1210
import S6Stampk12100
import SepOrk12100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12100 : ∃ rs, Rectangle 12 1 0 false rs :=
  instance_done (d:=12) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk12100.forest)
    (l:=EdenSix.Rk12100.inkL) (r:=EdenSix.Rk12100.inkR)
    (by decide +kernel) Raw.fitted1210 ik12100L ik12100R EdenSix.Rk12100.complete

theorem done1210 : Account 12 1 0 :=
  separate Raw.fitted1210 (by unfold shared; omega) rectk12100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1210
