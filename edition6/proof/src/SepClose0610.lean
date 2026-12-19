import SepFinish
import TriRawFit0610
import S6Stampk06100
import SepOrk06100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06100 : ∃ rs, Rectangle 6 1 0 false rs :=
  instance_done (d:=6) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk06100.forest)
    (l:=EdenSix.Rk06100.inkL) (r:=EdenSix.Rk06100.inkR)
    (by decide +kernel) Raw.fitted0610 ik06100L ik06100R EdenSix.Rk06100.complete

theorem done0610 : Account 6 1 0 :=
  separate Raw.fitted0610 (by unfold shared; omega) rectk06100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0610
