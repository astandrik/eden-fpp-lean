import SepFinish
import TriRawFit0412
import S6Stampk04120
import SepOrk04120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04120 : ∃ rs, Rectangle 4 1 2 false rs :=
  instance_done (d:=4) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk04120.forest)
    (l:=EdenSix.Rk04120.inkL) (r:=EdenSix.Rk04120.inkR)
    (by decide +kernel) Raw.fitted0412 ik04120L ik04120R EdenSix.Rk04120.complete

theorem done0412 : Account 4 1 2 :=
  separate Raw.fitted0412 (by unfold shared; omega) rectk04120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0412
