import SepFinish
import TriRawFit0400
import S6Stampk04000
import SepOrk04000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04000 : ∃ rs, Rectangle 4 0 0 false rs :=
  instance_done (d:=4) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk04000.forest)
    (l:=EdenSix.Rk04000.inkL) (r:=EdenSix.Rk04000.inkR)
    (by decide +kernel) Raw.fitted0400 ik04000L ik04000R EdenSix.Rk04000.complete

theorem done0400 : Account 4 0 0 :=
  separate Raw.fitted0400 (by unfold shared; omega) rectk04000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0400
