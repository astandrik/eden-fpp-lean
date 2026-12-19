import SepFinish
import TriRawFit0310
import S6Stampk03100
import SepOrk03100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03100 : ∃ rs, Rectangle 3 1 0 false rs :=
  instance_done (d:=3) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk03100.forest)
    (l:=EdenSix.Rk03100.inkL) (r:=EdenSix.Rk03100.inkR)
    (by decide +kernel) Raw.fitted0310 ik03100L ik03100R EdenSix.Rk03100.complete

theorem done0310 : Account 3 1 0 :=
  separate Raw.fitted0310 (by unfold shared; omega) rectk03100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0310
