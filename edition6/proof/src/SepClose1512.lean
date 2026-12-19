import SepFinish
import TriRawFit1512
import S6Stampk15120
import SepOrk15120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15120 : ∃ rs, Rectangle 15 1 2 false rs :=
  instance_done (d:=15) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk15120.forest)
    (l:=EdenSix.Rk15120.inkL) (r:=EdenSix.Rk15120.inkR)
    (by decide +kernel) Raw.fitted1512 ik15120L ik15120R EdenSix.Rk15120.complete

theorem done1512 : Account 15 1 2 :=
  separate Raw.fitted1512 (by unfold shared; omega) rectk15120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1512
