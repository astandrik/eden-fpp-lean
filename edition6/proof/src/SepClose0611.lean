import SepFinish
import TriRawFit0611
import S6Stampk06110
import SepOrk06110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06110 : ∃ rs, Rectangle 6 1 1 false rs :=
  instance_done (d:=6) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk06110.forest)
    (l:=EdenSix.Rk06110.inkL) (r:=EdenSix.Rk06110.inkR)
    (by decide +kernel) Raw.fitted0611 ik06110L ik06110R EdenSix.Rk06110.complete

theorem done0611 : Account 6 1 1 :=
  separate Raw.fitted0611 (by unfold shared; omega) rectk06110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0611
