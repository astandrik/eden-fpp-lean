import SepFinish
import TriRawFit1201
import S6Stampk12010
import SepOrk12010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12010 : ∃ rs, Rectangle 12 0 1 false rs :=
  instance_done (d:=12) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk12010.forest)
    (l:=EdenSix.Rk12010.inkL) (r:=EdenSix.Rk12010.inkR)
    (by decide +kernel) Raw.fitted1201 ik12010L ik12010R EdenSix.Rk12010.complete

theorem done1201 : Account 12 0 1 :=
  separate Raw.fitted1201 (by unfold shared; omega) rectk12010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1201
