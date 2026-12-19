import SepFinish
import TriRawFit1420
import S6Stampk14200
import SepOrk14200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14200 : ∃ rs, Rectangle 14 2 0 false rs :=
  instance_done (d:=14) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk14200.forest)
    (l:=EdenSix.Rk14200.inkL) (r:=EdenSix.Rk14200.inkR)
    (by decide +kernel) Raw.fitted1420 ik14200L ik14200R EdenSix.Rk14200.complete

theorem done1420 : Account 14 2 0 :=
  separate Raw.fitted1420 (by unfold shared; omega) rectk14200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1420
