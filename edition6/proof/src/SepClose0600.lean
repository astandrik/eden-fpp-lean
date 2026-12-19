import SepFinish
import TriRawFit0600
import S6Stampk06000
import SepOrk06000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06000 : ∃ rs, Rectangle 6 0 0 false rs :=
  instance_done (d:=6) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk06000.forest)
    (l:=EdenSix.Rk06000.inkL) (r:=EdenSix.Rk06000.inkR)
    (by decide +kernel) Raw.fitted0600 ik06000L ik06000R EdenSix.Rk06000.complete

theorem done0600 : Account 6 0 0 :=
  separate Raw.fitted0600 (by unfold shared; omega) rectk06000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0600
