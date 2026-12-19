import SepFinish
import TriRawFit1422
import S6Stampk14220
import SepOrk14220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14220 : ∃ rs, Rectangle 14 2 2 false rs :=
  instance_done (d:=14) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk14220.forest)
    (l:=EdenSix.Rk14220.inkL) (r:=EdenSix.Rk14220.inkR)
    (by decide +kernel) Raw.fitted1422 ik14220L ik14220R EdenSix.Rk14220.complete

theorem done1422 : Account 14 2 2 :=
  separate Raw.fitted1422 (by unfold shared; omega) rectk14220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1422
