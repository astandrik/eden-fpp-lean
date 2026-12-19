import SepFinish
import TriRawFit1311
import S6Stampk13110
import SepOrk13110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk13110 : ∃ rs, Rectangle 13 1 1 false rs :=
  instance_done (d:=13) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk13110.forest)
    (l:=EdenSix.Rk13110.inkL) (r:=EdenSix.Rk13110.inkR)
    (by decide +kernel) Raw.fitted1311 ik13110L ik13110R EdenSix.Rk13110.complete

theorem done1311 : Account 13 1 1 :=
  separate Raw.fitted1311 (by unfold shared; omega) rectk13110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1311
