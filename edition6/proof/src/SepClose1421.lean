import SepFinish
import TriRawFit1421
import S6Stampk14210
import SepOrk14210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14210 : ∃ rs, Rectangle 14 2 1 false rs :=
  instance_done (d:=14) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk14210.forest)
    (l:=EdenSix.Rk14210.inkL) (r:=EdenSix.Rk14210.inkR)
    (by decide +kernel) Raw.fitted1421 ik14210L ik14210R EdenSix.Rk14210.complete

theorem done1421 : Account 14 2 1 :=
  separate Raw.fitted1421 (by unfold shared; omega) rectk14210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1421
