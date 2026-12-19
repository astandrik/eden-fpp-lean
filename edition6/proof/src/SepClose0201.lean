import SepFinish
import TriRawFit0201
import S6Stampk02010
import SepOrk02010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02010 : ∃ rs, Rectangle 2 0 1 false rs :=
  instance_done (d:=2) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk02010.forest)
    (l:=EdenSix.Rk02010.inkL) (r:=EdenSix.Rk02010.inkR)
    (by decide +kernel) Raw.fitted0201 ik02010L ik02010R EdenSix.Rk02010.complete

theorem done0201 : Account 2 0 1 :=
  separate Raw.fitted0201 (by unfold shared; omega) rectk02010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0201
