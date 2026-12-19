import SepFinish
import TriRawFit1401
import S6Stampk14010
import SepOrk14010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk14010 : ∃ rs, Rectangle 14 0 1 false rs :=
  instance_done (d:=14) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk14010.forest)
    (l:=EdenSix.Rk14010.inkL) (r:=EdenSix.Rk14010.inkR)
    (by decide +kernel) Raw.fitted1401 ik14010L ik14010R EdenSix.Rk14010.complete

theorem done1401 : Account 14 0 1 :=
  separate Raw.fitted1401 (by unfold shared; omega) rectk14010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1401
