import SepFinish
import TriRawFit0111
import S6Stampk01110
import SepOrk01110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01110 : ∃ rs, Rectangle 1 1 1 false rs :=
  instance_done (d:=1) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk01110.forest)
    (l:=EdenSix.Rk01110.inkL) (r:=EdenSix.Rk01110.inkR)
    (by decide +kernel) Raw.fitted0111 ik01110L ik01110R EdenSix.Rk01110.complete

theorem done0111 : Account 1 1 1 :=
  separate Raw.fitted0111 (by unfold shared; omega) rectk01110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0111
