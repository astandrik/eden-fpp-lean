import SepFinish
import TriRawFit0410
import S6Stampk04100
import SepOrk04100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04100 : ∃ rs, Rectangle 4 1 0 false rs :=
  instance_done (d:=4) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk04100.forest)
    (l:=EdenSix.Rk04100.inkL) (r:=EdenSix.Rk04100.inkR)
    (by decide +kernel) Raw.fitted0410 ik04100L ik04100R EdenSix.Rk04100.complete

theorem done0410 : Account 4 1 0 :=
  separate Raw.fitted0410 (by unfold shared; omega) rectk04100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0410
