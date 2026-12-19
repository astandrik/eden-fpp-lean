import SepFinish
import TriRawFit1320
import S6Stampk13200
import SepOrk13200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13200 : ∃ rs, Rectangle 13 2 0 false rs :=
  instance_done (d:=13) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk13200.forest)
    (l:=EdenSix.Rk13200.inkL) (r:=EdenSix.Rk13200.inkR)
    (by decide +kernel) Raw.fitted1320 ik13200L ik13200R EdenSix.Rk13200.complete

theorem done1320 : Account 13 2 0 :=
  separate Raw.fitted1320 (by unfold shared; omega) rectk13200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1320
