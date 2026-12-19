import SepFinish
import TriRawFit0712
import S6Stampk07120
import SepOrk07120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07120 : ∃ rs, Rectangle 7 1 2 false rs :=
  instance_done (d:=7) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk07120.forest)
    (l:=EdenSix.Rk07120.inkL) (r:=EdenSix.Rk07120.inkR)
    (by decide +kernel) Raw.fitted0712 ik07120L ik07120R EdenSix.Rk07120.complete

theorem done0712 : Account 7 1 2 :=
  separate Raw.fitted0712 (by unfold shared; omega) rectk07120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0712
