import SepFinish
import TriRawFit0421
import S6Stampk04210
import SepOrk04210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04210 : ∃ rs, Rectangle 4 2 1 false rs :=
  instance_done (d:=4) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk04210.forest)
    (l:=EdenSix.Rk04210.inkL) (r:=EdenSix.Rk04210.inkR)
    (by decide +kernel) Raw.fitted0421 ik04210L ik04210R EdenSix.Rk04210.complete

theorem done0421 : Account 4 2 1 :=
  separate Raw.fitted0421 (by unfold shared; omega) rectk04210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0421
