import SepFinish
import TriRawFit0401
import S6Stampk04010
import SepOrk04010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk04010 : ∃ rs, Rectangle 4 0 1 false rs :=
  instance_done (d:=4) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk04010.forest)
    (l:=EdenSix.Rk04010.inkL) (r:=EdenSix.Rk04010.inkR)
    (by decide +kernel) Raw.fitted0401 ik04010L ik04010R EdenSix.Rk04010.complete

theorem done0401 : Account 4 0 1 :=
  separate Raw.fitted0401 (by unfold shared; omega) rectk04010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0401
