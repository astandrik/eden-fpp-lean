import SepFinish
import TriRawFit1212
import S6Stampk12120
import SepOrk12120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12120 : ∃ rs, Rectangle 12 1 2 false rs :=
  instance_done (d:=12) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk12120.forest)
    (l:=EdenSix.Rk12120.inkL) (r:=EdenSix.Rk12120.inkR)
    (by decide +kernel) Raw.fitted1212 ik12120L ik12120R EdenSix.Rk12120.complete

theorem done1212 : Account 12 1 2 :=
  separate Raw.fitted1212 (by unfold shared; omega) rectk12120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1212
