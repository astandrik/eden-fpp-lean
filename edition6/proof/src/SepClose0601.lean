import SepFinish
import TriRawFit0601
import S6Stampk06010
import SepOrk06010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06010 : ∃ rs, Rectangle 6 0 1 false rs :=
  instance_done (d:=6) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk06010.forest)
    (l:=EdenSix.Rk06010.inkL) (r:=EdenSix.Rk06010.inkR)
    (by decide +kernel) Raw.fitted0601 ik06010L ik06010R EdenSix.Rk06010.complete

theorem done0601 : Account 6 0 1 :=
  separate Raw.fitted0601 (by unfold shared; omega) rectk06010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0601
