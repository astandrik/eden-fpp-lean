import SepFinish
import TriRawFit0901
import S6Stampk09010
import SepOrk09010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09010 : ∃ rs, Rectangle 9 0 1 false rs :=
  instance_done (d:=9) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk09010.forest)
    (l:=EdenSix.Rk09010.inkL) (r:=EdenSix.Rk09010.inkR)
    (by decide +kernel) Raw.fitted0901 ik09010L ik09010R EdenSix.Rk09010.complete

theorem done0901 : Account 9 0 1 :=
  separate Raw.fitted0901 (by unfold shared; omega) rectk09010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0901
