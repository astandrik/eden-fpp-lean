import SepFinish
import TriRawFit1211
import S6Stampk12110
import SepOrk12110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12110 : ∃ rs, Rectangle 12 1 1 false rs :=
  instance_done (d:=12) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk12110.forest)
    (l:=EdenSix.Rk12110.inkL) (r:=EdenSix.Rk12110.inkR)
    (by decide +kernel) Raw.fitted1211 ik12110L ik12110R EdenSix.Rk12110.complete

theorem done1211 : Account 12 1 1 :=
  separate Raw.fitted1211 (by unfold shared; omega) rectk12110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1211
