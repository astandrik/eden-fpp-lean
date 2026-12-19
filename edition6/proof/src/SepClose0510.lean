import SepFinish
import TriRawFit0510
import S6Stampk05100
import SepOrk05100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05100 : ∃ rs, Rectangle 5 1 0 false rs :=
  instance_done (d:=5) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk05100.forest)
    (l:=EdenSix.Rk05100.inkL) (r:=EdenSix.Rk05100.inkR)
    (by decide +kernel) Raw.fitted0510 ik05100L ik05100R EdenSix.Rk05100.complete

theorem done0510 : Account 5 1 0 :=
  separate Raw.fitted0510 (by unfold shared; omega) rectk05100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0510
