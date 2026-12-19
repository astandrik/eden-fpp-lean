import SepFinish
import TriRawFit1501
import S6Stampk15010
import SepOrk15010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15010 : ∃ rs, Rectangle 15 0 1 false rs :=
  instance_done (d:=15) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk15010.forest)
    (l:=EdenSix.Rk15010.inkL) (r:=EdenSix.Rk15010.inkR)
    (by decide +kernel) Raw.fitted1501 ik15010L ik15010R EdenSix.Rk15010.complete

theorem done1501 : Account 15 0 1 :=
  separate Raw.fitted1501 (by unfold shared; omega) rectk15010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1501
