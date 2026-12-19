import SepFinish
import TriRawFit0411
import S6Stampk04110
import SepOrk04110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04110 : ∃ rs, Rectangle 4 1 1 false rs :=
  instance_done (d:=4) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk04110.forest)
    (l:=EdenSix.Rk04110.inkL) (r:=EdenSix.Rk04110.inkR)
    (by decide +kernel) Raw.fitted0411 ik04110L ik04110R EdenSix.Rk04110.complete

theorem done0411 : Account 4 1 1 :=
  separate Raw.fitted0411 (by unfold shared; omega) rectk04110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0411
