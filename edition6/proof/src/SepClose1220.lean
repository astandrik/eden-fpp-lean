import SepFinish
import TriRawFit1220
import S6Stampk12200
import SepOrk12200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12200 : ∃ rs, Rectangle 12 2 0 false rs :=
  instance_done (d:=12) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk12200.forest)
    (l:=EdenSix.Rk12200.inkL) (r:=EdenSix.Rk12200.inkR)
    (by decide +kernel) Raw.fitted1220 ik12200L ik12200R EdenSix.Rk12200.complete

theorem done1220 : Account 12 2 0 :=
  separate Raw.fitted1220 (by unfold shared; omega) rectk12200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1220
