import SepFinish
import TriRawFit1022
import S6Stampk10220
import SepOrk10220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10220 : ∃ rs, Rectangle 10 2 2 false rs :=
  instance_done (d:=10) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk10220.forest)
    (l:=EdenSix.Rk10220.inkL) (r:=EdenSix.Rk10220.inkR)
    (by decide +kernel) Raw.fitted1022 ik10220L ik10220R EdenSix.Rk10220.complete

theorem done1022 : Account 10 2 2 :=
  separate Raw.fitted1022 (by unfold shared; omega) rectk10220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1022
