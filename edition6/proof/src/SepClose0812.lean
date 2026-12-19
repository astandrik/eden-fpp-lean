import SepFinish
import TriRawFit0812
import S6Stampk08120
import SepOrk08120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08120 : ∃ rs, Rectangle 8 1 2 false rs :=
  instance_done (d:=8) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk08120.forest)
    (l:=EdenSix.Rk08120.inkL) (r:=EdenSix.Rk08120.inkR)
    (by decide +kernel) Raw.fitted0812 ik08120L ik08120R EdenSix.Rk08120.complete

theorem done0812 : Account 8 1 2 :=
  separate Raw.fitted0812 (by unfold shared; omega) rectk08120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0812
