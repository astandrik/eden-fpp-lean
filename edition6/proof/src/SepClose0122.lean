import SepFinish
import TriRawFit0122
import S6Stampk01220
import SepOrk01220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01220 : ∃ rs, Rectangle 1 2 2 false rs :=
  instance_done (d:=1) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk01220.forest)
    (l:=EdenSix.Rk01220.inkL) (r:=EdenSix.Rk01220.inkR)
    (by decide +kernel) Raw.fitted0122 ik01220L ik01220R EdenSix.Rk01220.complete

theorem done0122 : Account 1 2 2 :=
  separate Raw.fitted0122 (by unfold shared; omega) rectk01220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0122
