import SepFinish
import TriRawFit1511
import S6Stampk15110
import SepOrk15110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15110 : ∃ rs, Rectangle 15 1 1 false rs :=
  instance_done (d:=15) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk15110.forest)
    (l:=EdenSix.Rk15110.inkL) (r:=EdenSix.Rk15110.inkR)
    (by decide +kernel) Raw.fitted1511 ik15110L ik15110R EdenSix.Rk15110.complete

theorem done1511 : Account 15 1 1 :=
  separate Raw.fitted1511 (by unfold shared; omega) rectk15110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1511
