import SepFinish
import TriRawFit0222
import S6Stampk02220
import SepOrk02220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02220 : ∃ rs, Rectangle 2 2 2 false rs :=
  instance_done (d:=2) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk02220.forest)
    (l:=EdenSix.Rk02220.inkL) (r:=EdenSix.Rk02220.inkR)
    (by decide +kernel) Raw.fitted0222 ik02220L ik02220R EdenSix.Rk02220.complete

theorem done0222 : Account 2 2 2 :=
  separate Raw.fitted0222 (by unfold shared; omega) rectk02220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0222
