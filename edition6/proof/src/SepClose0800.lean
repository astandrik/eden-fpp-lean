import SepFinish
import TriRawFit0800
import S6Stampk08000
import SepOrk08000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08000 : ∃ rs, Rectangle 8 0 0 false rs :=
  instance_done (d:=8) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk08000.forest)
    (l:=EdenSix.Rk08000.inkL) (r:=EdenSix.Rk08000.inkR)
    (by decide +kernel) Raw.fitted0800 ik08000L ik08000R EdenSix.Rk08000.complete

theorem done0800 : Account 8 0 0 :=
  separate Raw.fitted0800 (by unfold shared; omega) rectk08000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0800
