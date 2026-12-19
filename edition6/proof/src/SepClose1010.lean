import SepFinish
import TriRawFit1010
import S6Stampk10100
import SepOrk10100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10100 : ∃ rs, Rectangle 10 1 0 false rs :=
  instance_done (d:=10) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk10100.forest)
    (l:=EdenSix.Rk10100.inkL) (r:=EdenSix.Rk10100.inkR)
    (by decide +kernel) Raw.fitted1010 ik10100L ik10100R EdenSix.Rk10100.complete

theorem done1010 : Account 10 1 0 :=
  separate Raw.fitted1010 (by unfold shared; omega) rectk10100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1010
