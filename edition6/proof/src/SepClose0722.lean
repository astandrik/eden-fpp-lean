import SepFinish
import TriRawFit0722
import S6Stampk07220
import SepOrk07220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07220 : ∃ rs, Rectangle 7 2 2 false rs :=
  instance_done (d:=7) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk07220.forest)
    (l:=EdenSix.Rk07220.inkL) (r:=EdenSix.Rk07220.inkR)
    (by decide +kernel) Raw.fitted0722 ik07220L ik07220R EdenSix.Rk07220.complete

theorem done0722 : Account 7 2 2 :=
  separate Raw.fitted0722 (by unfold shared; omega) rectk07220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0722
