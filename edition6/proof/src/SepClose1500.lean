import SepFinish
import TriRawFit1500
import S6Stampk15000
import SepOrk15000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15000 : ∃ rs, Rectangle 15 0 0 false rs :=
  instance_done (d:=15) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk15000.forest)
    (l:=EdenSix.Rk15000.inkL) (r:=EdenSix.Rk15000.inkR)
    (by decide +kernel) Raw.fitted1500 ik15000L ik15000R EdenSix.Rk15000.complete

theorem done1500 : Account 15 0 0 :=
  separate Raw.fitted1500 (by unfold shared; omega) rectk15000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1500
