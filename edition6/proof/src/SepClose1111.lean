import SepFinish
import TriRawFit1111
import S6Stampk11110
import SepOrk11110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk11110 : ∃ rs, Rectangle 11 1 1 false rs :=
  instance_done (d:=11) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk11110.forest)
    (l:=EdenSix.Rk11110.inkL) (r:=EdenSix.Rk11110.inkR)
    (by decide +kernel) Raw.fitted1111 ik11110L ik11110R EdenSix.Rk11110.complete

theorem done1111 : Account 11 1 1 :=
  separate Raw.fitted1111 (by unfold shared; omega) rectk11110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1111
