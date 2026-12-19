import SepFinish
import TriRawFit0220
import S6Stampk02200
import SepOrk02200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02200 : ∃ rs, Rectangle 2 2 0 false rs :=
  instance_done (d:=2) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk02200.forest)
    (l:=EdenSix.Rk02200.inkL) (r:=EdenSix.Rk02200.inkR)
    (by decide +kernel) Raw.fitted0220 ik02200L ik02200R EdenSix.Rk02200.complete

theorem done0220 : Account 2 2 0 :=
  separate Raw.fitted0220 (by unfold shared; omega) rectk02200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0220
