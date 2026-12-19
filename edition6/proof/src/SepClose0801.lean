import SepFinish
import TriRawFit0801
import S6Stampk08010
import SepOrk08010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk08010 : ∃ rs, Rectangle 8 0 1 false rs :=
  instance_done (d:=8) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk08010.forest)
    (l:=EdenSix.Rk08010.inkL) (r:=EdenSix.Rk08010.inkR)
    (by decide +kernel) Raw.fitted0801 ik08010L ik08010R EdenSix.Rk08010.complete

theorem done0801 : Account 8 0 1 :=
  separate Raw.fitted0801 (by unfold shared; omega) rectk08010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0801
