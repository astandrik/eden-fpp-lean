import SepFinish
import TriRawFit1012
import S6Stampk10120
import SepOrk10120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk10120 : ∃ rs, Rectangle 10 1 2 false rs :=
  instance_done (d:=10) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk10120.forest)
    (l:=EdenSix.Rk10120.inkL) (r:=EdenSix.Rk10120.inkR)
    (by decide +kernel) Raw.fitted1012 ik10120L ik10120R EdenSix.Rk10120.complete

theorem done1012 : Account 10 1 2 :=
  separate Raw.fitted1012 (by unfold shared; omega) rectk10120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1012
