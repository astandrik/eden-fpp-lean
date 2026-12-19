import SepFinish
import TriRawFit1001
import S6Stampk10010
import SepOrk10010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10010 : ∃ rs, Rectangle 10 0 1 false rs :=
  instance_done (d:=10) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk10010.forest)
    (l:=EdenSix.Rk10010.inkL) (r:=EdenSix.Rk10010.inkR)
    (by decide +kernel) Raw.fitted1001 ik10010L ik10010R EdenSix.Rk10010.complete

theorem done1001 : Account 10 0 1 :=
  separate Raw.fitted1001 (by unfold shared; omega) rectk10010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1001
