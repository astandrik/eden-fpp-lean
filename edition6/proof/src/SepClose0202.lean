import SepFinish
import TriRawFit0202
import S6Stampk02020
import SepOrk02020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02020 : ∃ rs, Rectangle 2 0 2 false rs :=
  instance_done (d:=2) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk02020.forest)
    (l:=EdenSix.Rk02020.inkL) (r:=EdenSix.Rk02020.inkR)
    (by decide +kernel) Raw.fitted0202 ik02020L ik02020R EdenSix.Rk02020.complete

theorem done0202 : Account 2 0 2 :=
  separate Raw.fitted0202 (by unfold shared; omega) rectk02020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0202
