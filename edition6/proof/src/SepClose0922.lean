import SepFinish
import TriRawFit0922
import S6Stampk09220
import SepOrk09220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09220 : ∃ rs, Rectangle 9 2 2 false rs :=
  instance_done (d:=9) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk09220.forest)
    (l:=EdenSix.Rk09220.inkL) (r:=EdenSix.Rk09220.inkR)
    (by decide +kernel) Raw.fitted0922 ik09220L ik09220R EdenSix.Rk09220.complete

theorem done0922 : Account 9 2 2 :=
  separate Raw.fitted0922 (by unfold shared; omega) rectk09220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0922
