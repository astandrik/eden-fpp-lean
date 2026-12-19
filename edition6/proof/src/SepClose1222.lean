import SepFinish
import TriRawFit1222
import S6Stampk12220
import SepOrk12220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12220 : ∃ rs, Rectangle 12 2 2 false rs :=
  instance_done (d:=12) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk12220.forest)
    (l:=EdenSix.Rk12220.inkL) (r:=EdenSix.Rk12220.inkR)
    (by decide +kernel) Raw.fitted1222 ik12220L ik12220R EdenSix.Rk12220.complete

theorem done1222 : Account 12 2 2 :=
  separate Raw.fitted1222 (by unfold shared; omega) rectk12220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1222
