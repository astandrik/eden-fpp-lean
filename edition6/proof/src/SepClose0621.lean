import SepFinish
import TriRawFit0621
import S6Stampk06210
import SepOrk06210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06210 : ∃ rs, Rectangle 6 2 1 false rs :=
  instance_done (d:=6) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk06210.forest)
    (l:=EdenSix.Rk06210.inkL) (r:=EdenSix.Rk06210.inkR)
    (by decide +kernel) Raw.fitted0621 ik06210L ik06210R EdenSix.Rk06210.complete

theorem done0621 : Account 6 2 1 :=
  separate Raw.fitted0621 (by unfold shared; omega) rectk06210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0621
