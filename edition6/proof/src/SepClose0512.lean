import SepFinish
import TriRawFit0512
import S6Stampk05120
import SepOrk05120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05120 : ∃ rs, Rectangle 5 1 2 false rs :=
  instance_done (d:=5) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk05120.forest)
    (l:=EdenSix.Rk05120.inkL) (r:=EdenSix.Rk05120.inkR)
    (by decide +kernel) Raw.fitted0512 ik05120L ik05120R EdenSix.Rk05120.complete

theorem done0512 : Account 5 1 2 :=
  separate Raw.fitted0512 (by unfold shared; omega) rectk05120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0512
