import SepFinish
import TriRawFit1101
import S6Stampk11010
import SepOrk11010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11010 : ∃ rs, Rectangle 11 0 1 false rs :=
  instance_done (d:=11) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk11010.forest)
    (l:=EdenSix.Rk11010.inkL) (r:=EdenSix.Rk11010.inkR)
    (by decide +kernel) Raw.fitted1101 ik11010L ik11010R EdenSix.Rk11010.complete

theorem done1101 : Account 11 0 1 :=
  separate Raw.fitted1101 (by unfold shared; omega) rectk11010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1101
