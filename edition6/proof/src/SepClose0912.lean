import SepFinish
import TriRawFit0912
import S6Stampk09120
import SepOrk09120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09120 : ∃ rs, Rectangle 9 1 2 false rs :=
  instance_done (d:=9) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk09120.forest)
    (l:=EdenSix.Rk09120.inkL) (r:=EdenSix.Rk09120.inkR)
    (by decide +kernel) Raw.fitted0912 ik09120L ik09120R EdenSix.Rk09120.complete

theorem done0912 : Account 9 1 2 :=
  separate Raw.fitted0912 (by unfold shared; omega) rectk09120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0912
