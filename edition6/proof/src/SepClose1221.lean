import SepFinish
import TriRawFit1221
import S6Stampk12210
import SepOrk12210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12210 : ∃ rs, Rectangle 12 2 1 false rs :=
  instance_done (d:=12) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk12210.forest)
    (l:=EdenSix.Rk12210.inkL) (r:=EdenSix.Rk12210.inkR)
    (by decide +kernel) Raw.fitted1221 ik12210L ik12210R EdenSix.Rk12210.complete

theorem done1221 : Account 12 2 1 :=
  separate Raw.fitted1221 (by unfold shared; omega) rectk12210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1221
