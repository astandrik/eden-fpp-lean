import SepFinish
import TriRawFit1000
import S6Stampk10000
import SepOrk10000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10000 : ∃ rs, Rectangle 10 0 0 false rs :=
  instance_done (d:=10) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk10000.forest)
    (l:=EdenSix.Rk10000.inkL) (r:=EdenSix.Rk10000.inkR)
    (by decide +kernel) Raw.fitted1000 ik10000L ik10000R EdenSix.Rk10000.complete

theorem done1000 : Account 10 0 0 :=
  separate Raw.fitted1000 (by unfold shared; omega) rectk10000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1000
