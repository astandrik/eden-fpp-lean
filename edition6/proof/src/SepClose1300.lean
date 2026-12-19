import SepFinish
import TriRawFit1300
import S6Stampk13000
import SepOrk13000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13000 : ∃ rs, Rectangle 13 0 0 false rs :=
  instance_done (d:=13) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk13000.forest)
    (l:=EdenSix.Rk13000.inkL) (r:=EdenSix.Rk13000.inkR)
    (by decide +kernel) Raw.fitted1300 ik13000L ik13000R EdenSix.Rk13000.complete

theorem done1300 : Account 13 0 0 :=
  separate Raw.fitted1300 (by unfold shared; omega) rectk13000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1300
