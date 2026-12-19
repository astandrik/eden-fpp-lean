import SepFinish
import TriRawFit1200
import S6Stampk12000
import SepOrk12000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12000 : ∃ rs, Rectangle 12 0 0 false rs :=
  instance_done (d:=12) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk12000.forest)
    (l:=EdenSix.Rk12000.inkL) (r:=EdenSix.Rk12000.inkR)
    (by decide +kernel) Raw.fitted1200 ik12000L ik12000R EdenSix.Rk12000.complete

theorem done1200 : Account 12 0 0 :=
  separate Raw.fitted1200 (by unfold shared; omega) rectk12000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1200
