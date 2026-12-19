import SepFinish
import TriRawFit1011
import S6Stampk10110
import SepOrk10110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10110 : ∃ rs, Rectangle 10 1 1 false rs :=
  instance_done (d:=10) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk10110.forest)
    (l:=EdenSix.Rk10110.inkL) (r:=EdenSix.Rk10110.inkR)
    (by decide +kernel) Raw.fitted1011 ik10110L ik10110R EdenSix.Rk10110.complete

theorem done1011 : Account 10 1 1 :=
  separate Raw.fitted1011 (by unfold shared; omega) rectk10110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1011
