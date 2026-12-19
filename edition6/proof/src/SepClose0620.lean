import SepFinish
import TriRawFit0620
import S6Stampk06200
import SepOrk06200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06200 : ∃ rs, Rectangle 6 2 0 false rs :=
  instance_done (d:=6) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk06200.forest)
    (l:=EdenSix.Rk06200.inkL) (r:=EdenSix.Rk06200.inkR)
    (by decide +kernel) Raw.fitted0620 ik06200L ik06200R EdenSix.Rk06200.complete

theorem done0620 : Account 6 2 0 :=
  separate Raw.fitted0620 (by unfold shared; omega) rectk06200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0620
