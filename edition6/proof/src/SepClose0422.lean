import SepFinish
import TriRawFit0422
import S6Stampk04220
import SepOrk04220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04220 : ∃ rs, Rectangle 4 2 2 false rs :=
  instance_done (d:=4) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk04220.forest)
    (l:=EdenSix.Rk04220.inkL) (r:=EdenSix.Rk04220.inkR)
    (by decide +kernel) Raw.fitted0422 ik04220L ik04220R EdenSix.Rk04220.complete

theorem done0422 : Account 4 2 2 :=
  separate Raw.fitted0422 (by unfold shared; omega) rectk04220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0422
