import SepFinish
import TriRawFit0921
import S6Stampk09210
import SepOrk09210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09210 : ∃ rs, Rectangle 9 2 1 false rs :=
  instance_done (d:=9) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk09210.forest)
    (l:=EdenSix.Rk09210.inkL) (r:=EdenSix.Rk09210.inkR)
    (by decide +kernel) Raw.fitted0921 ik09210L ik09210R EdenSix.Rk09210.complete

theorem done0921 : Account 9 2 1 :=
  separate Raw.fitted0921 (by unfold shared; omega) rectk09210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0921
