import SepFinish
import TriRawFit1602
import S6Stampk16020
import SepOrk16020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk16020 : ∃ rs, Rectangle 16 0 2 false rs :=
  instance_done (d:=16) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk16020.forest)
    (l:=EdenSix.Rk16020.inkL) (r:=EdenSix.Rk16020.inkR)
    (by decide +kernel) Raw.fitted1602 ik16020L ik16020R EdenSix.Rk16020.complete

theorem done1602 : Account 16 0 2 :=
  separate Raw.fitted1602 (by unfold shared; omega) rectk16020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1602
