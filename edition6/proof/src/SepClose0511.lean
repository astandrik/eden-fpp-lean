import SepFinish
import TriRawFit0511
import S6Stampk05110
import SepOrk05110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05110 : ∃ rs, Rectangle 5 1 1 false rs :=
  instance_done (d:=5) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk05110.forest)
    (l:=EdenSix.Rk05110.inkL) (r:=EdenSix.Rk05110.inkR)
    (by decide +kernel) Raw.fitted0511 ik05110L ik05110R EdenSix.Rk05110.complete

theorem done0511 : Account 5 1 1 :=
  separate Raw.fitted0511 (by unfold shared; omega) rectk05110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0511
