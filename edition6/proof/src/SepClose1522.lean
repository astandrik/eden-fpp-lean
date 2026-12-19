import SepFinish
import TriRawFit1522
import S6Stampk15220
import SepOrk15220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15220 : ∃ rs, Rectangle 15 2 2 false rs :=
  instance_done (d:=15) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk15220.forest)
    (l:=EdenSix.Rk15220.inkL) (r:=EdenSix.Rk15220.inkR)
    (by decide +kernel) Raw.fitted1522 ik15220L ik15220R EdenSix.Rk15220.complete

theorem done1522 : Account 15 2 2 :=
  separate Raw.fitted1522 (by unfold shared; omega) rectk15220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1522
