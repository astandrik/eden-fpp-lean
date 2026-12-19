import SepFinish
import TriRawFit1400
import S6Stampk14000
import SepOrk14000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14000 : ∃ rs, Rectangle 14 0 0 false rs :=
  instance_done (d:=14) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk14000.forest)
    (l:=EdenSix.Rk14000.inkL) (r:=EdenSix.Rk14000.inkR)
    (by decide +kernel) Raw.fitted1400 ik14000L ik14000R EdenSix.Rk14000.complete

theorem done1400 : Account 14 0 0 :=
  separate Raw.fitted1400 (by unfold shared; omega) rectk14000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1400
