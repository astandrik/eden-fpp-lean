import SepFinish
import TriRawFit0710
import S6Stampk07100
import SepOrk07100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07100 : ∃ rs, Rectangle 7 1 0 false rs :=
  instance_done (d:=7) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk07100.forest)
    (l:=EdenSix.Rk07100.inkL) (r:=EdenSix.Rk07100.inkR)
    (by decide +kernel) Raw.fitted0710 ik07100L ik07100R EdenSix.Rk07100.complete

theorem done0710 : Account 7 1 0 :=
  separate Raw.fitted0710 (by unfold shared; omega) rectk07100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0710
