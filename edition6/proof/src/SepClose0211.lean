import SepFinish
import TriRawFit0211
import S6Stampk02110
import SepOrk02110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02110 : ∃ rs, Rectangle 2 1 1 false rs :=
  instance_done (d:=2) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk02110.forest)
    (l:=EdenSix.Rk02110.inkL) (r:=EdenSix.Rk02110.inkR)
    (by decide +kernel) Raw.fitted0211 ik02110L ik02110R EdenSix.Rk02110.complete

theorem done0211 : Account 2 1 1 :=
  separate Raw.fitted0211 (by unfold shared; omega) rectk02110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0211
