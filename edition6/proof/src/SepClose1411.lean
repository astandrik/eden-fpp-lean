import SepFinish
import TriRawFit1411
import S6Stampk14110
import SepOrk14110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14110 : ∃ rs, Rectangle 14 1 1 false rs :=
  instance_done (d:=14) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk14110.forest)
    (l:=EdenSix.Rk14110.inkL) (r:=EdenSix.Rk14110.inkR)
    (by decide +kernel) Raw.fitted1411 ik14110L ik14110R EdenSix.Rk14110.complete

theorem done1411 : Account 14 1 1 :=
  separate Raw.fitted1411 (by unfold shared; omega) rectk14110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1411
