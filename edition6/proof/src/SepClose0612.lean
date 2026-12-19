import SepFinish
import TriRawFit0612
import S6Stampk06120
import SepOrk06120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06120 : ∃ rs, Rectangle 6 1 2 false rs :=
  instance_done (d:=6) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk06120.forest)
    (l:=EdenSix.Rk06120.inkL) (r:=EdenSix.Rk06120.inkR)
    (by decide +kernel) Raw.fitted0612 ik06120L ik06120R EdenSix.Rk06120.complete

theorem done0612 : Account 6 1 2 :=
  separate Raw.fitted0612 (by unfold shared; omega) rectk06120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0612
