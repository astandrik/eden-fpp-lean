import SepFinish
import TriRawFit1402
import S6Stampk14020
import SepOrk14020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14020 : ∃ rs, Rectangle 14 0 2 false rs :=
  instance_done (d:=14) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk14020.forest)
    (l:=EdenSix.Rk14020.inkL) (r:=EdenSix.Rk14020.inkR)
    (by decide +kernel) Raw.fitted1402 ik14020L ik14020R EdenSix.Rk14020.complete

theorem done1402 : Account 14 0 2 :=
  separate Raw.fitted1402 (by unfold shared; omega) rectk14020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1402
