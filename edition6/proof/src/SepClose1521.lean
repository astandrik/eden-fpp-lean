import SepFinish
import TriRawFit1521
import S6Stampk15210
import SepOrk15210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15210 : ∃ rs, Rectangle 15 2 1 false rs :=
  instance_done (d:=15) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk15210.forest)
    (l:=EdenSix.Rk15210.inkL) (r:=EdenSix.Rk15210.inkR)
    (by decide +kernel) Raw.fitted1521 ik15210L ik15210R EdenSix.Rk15210.complete

theorem done1521 : Account 15 2 1 :=
  separate Raw.fitted1521 (by unfold shared; omega) rectk15210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1521
