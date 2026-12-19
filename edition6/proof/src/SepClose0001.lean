import SepFinish
import TriRawFit0001
import S6Stampk00010
import SepOrk00010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk00010 : ∃ rs, Rectangle 0 0 1 false rs :=
  instance_done (d:=0) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk00010.forest)
    (l:=EdenSix.Rk00010.inkL) (r:=EdenSix.Rk00010.inkR)
    (by decide +kernel) Raw.fitted0001 ik00010L ik00010R EdenSix.Rk00010.complete

theorem done0001 : Account 0 0 1 :=
  separate Raw.fitted0001 (by unfold shared; omega) rectk00010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0001
