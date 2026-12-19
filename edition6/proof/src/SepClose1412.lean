import SepFinish
import TriRawFit1412
import S6Stampk14120
import SepOrk14120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14120 : ∃ rs, Rectangle 14 1 2 false rs :=
  instance_done (d:=14) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk14120.forest)
    (l:=EdenSix.Rk14120.inkL) (r:=EdenSix.Rk14120.inkR)
    (by decide +kernel) Raw.fitted1412 ik14120L ik14120R EdenSix.Rk14120.complete

theorem done1412 : Account 14 1 2 :=
  separate Raw.fitted1412 (by unfold shared; omega) rectk14120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1412
