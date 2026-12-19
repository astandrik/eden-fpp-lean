import SepFinish
import TriRawFit1510
import S6Stampk15100
import SepOrk15100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15100 : ∃ rs, Rectangle 15 1 0 false rs :=
  instance_done (d:=15) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk15100.forest)
    (l:=EdenSix.Rk15100.inkL) (r:=EdenSix.Rk15100.inkR)
    (by decide +kernel) Raw.fitted1510 ik15100L ik15100R EdenSix.Rk15100.complete

theorem done1510 : Account 15 1 0 :=
  separate Raw.fitted1510 (by unfold shared; omega) rectk15100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1510
