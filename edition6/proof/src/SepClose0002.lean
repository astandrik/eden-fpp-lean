import SepFinish
import TriRawFit0002
import S6Stampk00020
import SepOrk00020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk00020 : ∃ rs, Rectangle 0 0 2 false rs :=
  instance_done (d:=0) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk00020.forest)
    (l:=EdenSix.Rk00020.inkL) (r:=EdenSix.Rk00020.inkR)
    (by decide +kernel) Raw.fitted0002 ik00020L ik00020R EdenSix.Rk00020.complete

theorem done0002 : Account 0 0 2 :=
  separate Raw.fitted0002 (by unfold shared; omega) rectk00020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0002
