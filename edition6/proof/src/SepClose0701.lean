import SepFinish
import TriRawFit0701
import S6Stampk07010
import SepOrk07010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07010 : ∃ rs, Rectangle 7 0 1 false rs :=
  instance_done (d:=7) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk07010.forest)
    (l:=EdenSix.Rk07010.inkL) (r:=EdenSix.Rk07010.inkR)
    (by decide +kernel) Raw.fitted0701 ik07010L ik07010R EdenSix.Rk07010.complete

theorem done0701 : Account 7 0 1 :=
  separate Raw.fitted0701 (by unfold shared; omega) rectk07010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0701
