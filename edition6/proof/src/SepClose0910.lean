import SepFinish
import TriRawFit0910
import S6Stampk09100
import SepOrk09100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09100 : ∃ rs, Rectangle 9 1 0 false rs :=
  instance_done (d:=9) (m:=1) (n:=0) (g:=false) (u:=EdenSix.Rk09100.forest)
    (l:=EdenSix.Rk09100.inkL) (r:=EdenSix.Rk09100.inkR)
    (by decide +kernel) Raw.fitted0910 ik09100L ik09100R EdenSix.Rk09100.complete

theorem done0910 : Account 9 1 0 :=
  separate Raw.fitted0910 (by unfold shared; omega) rectk09100

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0910
