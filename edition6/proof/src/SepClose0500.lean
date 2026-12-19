import SepFinish
import TriRawFit0500
import S6Stampk05000
import SepOrk05000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05000 : ∃ rs, Rectangle 5 0 0 false rs :=
  instance_done (d:=5) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk05000.forest)
    (l:=EdenSix.Rk05000.inkL) (r:=EdenSix.Rk05000.inkR)
    (by decide +kernel) Raw.fitted0500 ik05000L ik05000R EdenSix.Rk05000.complete

theorem done0500 : Account 5 0 0 :=
  separate Raw.fitted0500 (by unfold shared; omega) rectk05000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0500
