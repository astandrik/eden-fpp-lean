import SepFinish
import TriRawFit1322
import S6Stampk13220
import SepOrk13220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13220 : ∃ rs, Rectangle 13 2 2 false rs :=
  instance_done (d:=13) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk13220.forest)
    (l:=EdenSix.Rk13220.inkL) (r:=EdenSix.Rk13220.inkR)
    (by decide +kernel) Raw.fitted1322 ik13220L ik13220R EdenSix.Rk13220.complete

theorem done1322 : Account 13 2 2 :=
  separate Raw.fitted1322 (by unfold shared; omega) rectk13220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1322
