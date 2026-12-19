import SepFinish
import TriRawFit0101
import S6Stampk01010
import SepOrk01010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01010 : ∃ rs, Rectangle 1 0 1 false rs :=
  instance_done (d:=1) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk01010.forest)
    (l:=EdenSix.Rk01010.inkL) (r:=EdenSix.Rk01010.inkR)
    (by decide +kernel) Raw.fitted0101 ik01010L ik01010R EdenSix.Rk01010.complete

theorem done0101 : Account 1 0 1 :=
  separate Raw.fitted0101 (by unfold shared; omega) rectk01010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0101
