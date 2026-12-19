import SepFinish
import TriRawFit0120
import S6Stampk01200
import SepOrk01200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01200 : ∃ rs, Rectangle 1 2 0 false rs :=
  instance_done (d:=1) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk01200.forest)
    (l:=EdenSix.Rk01200.inkL) (r:=EdenSix.Rk01200.inkR)
    (by decide +kernel) Raw.fitted0120 ik01200L ik01200R EdenSix.Rk01200.complete

theorem done0120 : Account 1 2 0 :=
  separate Raw.fitted0120 (by unfold shared; omega) rectk01200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0120
