import SepFinish
import TriRawFit1102
import S6Stampk11020
import SepOrk11020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11020 : ∃ rs, Rectangle 11 0 2 false rs :=
  instance_done (d:=11) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk11020.forest)
    (l:=EdenSix.Rk11020.inkL) (r:=EdenSix.Rk11020.inkR)
    (by decide +kernel) Raw.fitted1102 ik11020L ik11020R EdenSix.Rk11020.complete

theorem done1102 : Account 11 0 2 :=
  separate Raw.fitted1102 (by unfold shared; omega) rectk11020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1102
