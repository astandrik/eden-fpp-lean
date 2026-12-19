import SepFinish
import TriRawFit0420
import S6Stampk04200
import SepOrk04200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04200 : ∃ rs, Rectangle 4 2 0 false rs :=
  instance_done (d:=4) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk04200.forest)
    (l:=EdenSix.Rk04200.inkL) (r:=EdenSix.Rk04200.inkR)
    (by decide +kernel) Raw.fitted0420 ik04200L ik04200R EdenSix.Rk04200.complete

theorem done0420 : Account 4 2 0 :=
  separate Raw.fitted0420 (by unfold shared; omega) rectk04200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0420
