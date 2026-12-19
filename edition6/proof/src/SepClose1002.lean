import SepFinish
import TriRawFit1002
import S6Stampk10020
import SepOrk10020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10020 : ∃ rs, Rectangle 10 0 2 false rs :=
  instance_done (d:=10) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk10020.forest)
    (l:=EdenSix.Rk10020.inkL) (r:=EdenSix.Rk10020.inkR)
    (by decide +kernel) Raw.fitted1002 ik10020L ik10020R EdenSix.Rk10020.complete

theorem done1002 : Account 10 0 2 :=
  separate Raw.fitted1002 (by unfold shared; omega) rectk10020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1002
