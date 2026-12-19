import SepFinish
import TriRawFit0000
import S6Stampk00000
import SepOrk00000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk00000 : ∃ rs, Rectangle 0 0 0 false rs :=
  instance_done (d:=0) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk00000.forest)
    (l:=EdenSix.Rk00000.inkL) (r:=EdenSix.Rk00000.inkR)
    (by decide +kernel) Raw.fitted0000 ik00000L ik00000R EdenSix.Rk00000.complete

theorem done0000 : Account 0 0 0 :=
  separate Raw.fitted0000 (by unfold shared; omega) rectk00000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0000
