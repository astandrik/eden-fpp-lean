import SepFinish
import TriRawFit0622
import S6Stampk06220
import SepOrk06220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06220 : ∃ rs, Rectangle 6 2 2 false rs :=
  instance_done (d:=6) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk06220.forest)
    (l:=EdenSix.Rk06220.inkL) (r:=EdenSix.Rk06220.inkR)
    (by decide +kernel) Raw.fitted0622 ik06220L ik06220R EdenSix.Rk06220.complete

theorem done0622 : Account 6 2 2 :=
  separate Raw.fitted0622 (by unfold shared; omega) rectk06220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0622
