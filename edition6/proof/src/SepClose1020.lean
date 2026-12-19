import SepFinish
import TriRawFit1020
import S6Stampk10200
import SepOrk10200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10200 : ∃ rs, Rectangle 10 2 0 false rs :=
  instance_done (d:=10) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk10200.forest)
    (l:=EdenSix.Rk10200.inkL) (r:=EdenSix.Rk10200.inkR)
    (by decide +kernel) Raw.fitted1020 ik10200L ik10200R EdenSix.Rk10200.complete

theorem done1020 : Account 10 2 0 :=
  separate Raw.fitted1020 (by unfold shared; omega) rectk10200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1020
