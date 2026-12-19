import SepFinish
import TriRawFit1301
import S6Stampk13010
import SepOrk13010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13010 : ∃ rs, Rectangle 13 0 1 false rs :=
  instance_done (d:=13) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk13010.forest)
    (l:=EdenSix.Rk13010.inkL) (r:=EdenSix.Rk13010.inkR)
    (by decide +kernel) Raw.fitted1301 ik13010L ik13010R EdenSix.Rk13010.complete

theorem done1301 : Account 13 0 1 :=
  separate Raw.fitted1301 (by unfold shared; omega) rectk13010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1301
