import SepFinish
import TriRawFit0112
import S6Stampk01120
import SepOrk01120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01120 : ∃ rs, Rectangle 1 1 2 false rs :=
  instance_done (d:=1) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk01120.forest)
    (l:=EdenSix.Rk01120.inkL) (r:=EdenSix.Rk01120.inkR)
    (by decide +kernel) Raw.fitted0112 ik01120L ik01120R EdenSix.Rk01120.complete

theorem done0112 : Account 1 1 2 :=
  separate Raw.fitted0112 (by unfold shared; omega) rectk01120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0112
