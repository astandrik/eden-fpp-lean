import SepFinish
import TriRawFit1021
import S6Stampk10210
import SepOrk10210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10210 : ∃ rs, Rectangle 10 2 1 false rs :=
  instance_done (d:=10) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk10210.forest)
    (l:=EdenSix.Rk10210.inkL) (r:=EdenSix.Rk10210.inkR)
    (by decide +kernel) Raw.fitted1021 ik10210L ik10210R EdenSix.Rk10210.complete

theorem done1021 : Account 10 2 1 :=
  separate Raw.fitted1021 (by unfold shared; omega) rectk10210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1021
