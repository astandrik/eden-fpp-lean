import SepFinish
import TriRawFit1410
import S6Stampk14100
import SepOrk14100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14100 : ∃ rs, Rectangle 14 1 0 false rs :=
  instance_done (d:=14) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk14100.forest)
    (l:=EdenSix.Rk14100.inkL) (r:=EdenSix.Rk14100.inkR)
    (by decide +kernel) Raw.fitted1410 ik14100L ik14100R EdenSix.Rk14100.complete

theorem done1410 : Account 14 1 0 :=
  separate Raw.fitted1410 (by unfold shared; omega) rectk14100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1410
