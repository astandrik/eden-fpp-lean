import SepFinish
import TriRawFit1310
import S6Stampk13100
import SepOrk13100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13100 : ∃ rs, Rectangle 13 1 0 false rs :=
  instance_done (d:=13) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk13100.forest)
    (l:=EdenSix.Rk13100.inkL) (r:=EdenSix.Rk13100.inkR)
    (by decide +kernel) Raw.fitted1310 ik13100L ik13100R EdenSix.Rk13100.complete

theorem done1310 : Account 13 1 0 :=
  separate Raw.fitted1310 (by unfold shared; omega) rectk13100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1310
