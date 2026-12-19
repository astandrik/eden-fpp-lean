import SepFinish
import TriRawFit0802
import S6Stampk08020
import SepOrk08020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08020 : ∃ rs, Rectangle 8 0 2 false rs :=
  instance_done (d:=8) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk08020.forest)
    (l:=EdenSix.Rk08020.inkL) (r:=EdenSix.Rk08020.inkR)
    (by decide +kernel) Raw.fitted0802 ik08020L ik08020R EdenSix.Rk08020.complete

theorem done0802 : Account 8 0 2 :=
  separate Raw.fitted0802 (by unfold shared; omega) rectk08020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0802
