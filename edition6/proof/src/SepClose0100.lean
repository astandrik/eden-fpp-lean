import SepFinish
import TriRawFit0100
import S6Stampk01000
import SepOrk01000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01000 : ∃ rs, Rectangle 1 0 0 false rs :=
  instance_done (d:=1) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk01000.forest)
    (l:=EdenSix.Rk01000.inkL) (r:=EdenSix.Rk01000.inkR)
    (by decide +kernel) Raw.fitted0100 ik01000L ik01000R EdenSix.Rk01000.complete

theorem done0100 : Account 1 0 0 :=
  separate Raw.fitted0100 (by unfold shared; omega) rectk01000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0100
