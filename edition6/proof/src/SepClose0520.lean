import SepFinish
import TriRawFit0520
import S6Stampk05200
import SepOrk05200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05200 : ∃ rs, Rectangle 5 2 0 false rs :=
  instance_done (d:=5) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk05200.forest)
    (l:=EdenSix.Rk05200.inkL) (r:=EdenSix.Rk05200.inkR)
    (by decide +kernel) Raw.fitted0520 ik05200L ik05200R EdenSix.Rk05200.complete

theorem done0520 : Account 5 2 0 :=
  separate Raw.fitted0520 (by unfold shared; omega) rectk05200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0520
