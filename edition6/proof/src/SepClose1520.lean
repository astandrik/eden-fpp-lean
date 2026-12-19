import SepFinish
import TriRawFit1520
import S6Stampk15200
import SepOrk15200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15200 : ∃ rs, Rectangle 15 2 0 false rs :=
  instance_done (d:=15) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk15200.forest)
    (l:=EdenSix.Rk15200.inkL) (r:=EdenSix.Rk15200.inkR)
    (by decide +kernel) Raw.fitted1520 ik15200L ik15200R EdenSix.Rk15200.complete

theorem done1520 : Account 15 2 0 :=
  separate Raw.fitted1520 (by unfold shared; omega) rectk15200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1520
