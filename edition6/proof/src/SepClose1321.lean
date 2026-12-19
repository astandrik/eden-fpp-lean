import SepFinish
import TriRawFit1321
import S6Stampk13210
import SepOrk13210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13210 : ∃ rs, Rectangle 13 2 1 false rs :=
  instance_done (d:=13) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk13210.forest)
    (l:=EdenSix.Rk13210.inkL) (r:=EdenSix.Rk13210.inkR)
    (by decide +kernel) Raw.fitted1321 ik13210L ik13210R EdenSix.Rk13210.complete

theorem done1321 : Account 13 2 1 :=
  separate Raw.fitted1321 (by unfold shared; omega) rectk13210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1321
