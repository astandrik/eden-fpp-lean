import SepFinish
import TriRawFit0911
import S6Stampk09110
import SepOrk09110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09110 : ∃ rs, Rectangle 9 1 1 false rs :=
  instance_done (d:=9) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk09110.forest)
    (l:=EdenSix.Rk09110.inkL) (r:=EdenSix.Rk09110.inkR)
    (by decide +kernel) Raw.fitted0911 ik09110L ik09110R EdenSix.Rk09110.complete

theorem done0911 : Account 9 1 1 :=
  separate Raw.fitted0911 (by unfold shared; omega) rectk09110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0911
