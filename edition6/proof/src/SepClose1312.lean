import SepFinish
import TriRawFit1312
import S6Stampk13120
import SepOrk13120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13120 : ∃ rs, Rectangle 13 1 2 false rs :=
  instance_done (d:=13) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk13120.forest)
    (l:=EdenSix.Rk13120.inkL) (r:=EdenSix.Rk13120.inkR)
    (by decide +kernel) Raw.fitted1312 ik13120L ik13120R EdenSix.Rk13120.complete

theorem done1312 : Account 13 1 2 :=
  separate Raw.fitted1312 (by unfold shared; omega) rectk13120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1312
