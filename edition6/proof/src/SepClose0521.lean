import SepFinish
import TriRawFit0521
import S6Stampk05210
import SepOrk05210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05210 : ∃ rs, Rectangle 5 2 1 false rs :=
  instance_done (d:=5) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk05210.forest)
    (l:=EdenSix.Rk05210.inkL) (r:=EdenSix.Rk05210.inkR)
    (by decide +kernel) Raw.fitted0521 ik05210L ik05210R EdenSix.Rk05210.complete

theorem done0521 : Account 5 2 1 :=
  separate Raw.fitted0521 (by unfold shared; omega) rectk05210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0521
