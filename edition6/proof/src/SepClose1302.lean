import SepFinish
import TriRawFit1302
import S6Stampk13020
import SepOrk13020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13020 : ∃ rs, Rectangle 13 0 2 false rs :=
  instance_done (d:=13) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk13020.forest)
    (l:=EdenSix.Rk13020.inkL) (r:=EdenSix.Rk13020.inkR)
    (by decide +kernel) Raw.fitted1302 ik13020L ik13020R EdenSix.Rk13020.complete

theorem done1302 : Account 13 0 2 :=
  separate Raw.fitted1302 (by unfold shared; omega) rectk13020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1302
