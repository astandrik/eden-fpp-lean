import SepFinish
import TriRawFit0402
import S6Stampk04020
import SepOrk04020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04020 : ∃ rs, Rectangle 4 0 2 false rs :=
  instance_done (d:=4) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk04020.forest)
    (l:=EdenSix.Rk04020.inkL) (r:=EdenSix.Rk04020.inkR)
    (by decide +kernel) Raw.fitted0402 ik04020L ik04020R EdenSix.Rk04020.complete

theorem done0402 : Account 4 0 2 :=
  separate Raw.fitted0402 (by unfold shared; omega) rectk04020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0402
