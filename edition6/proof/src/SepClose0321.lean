import SepFinish
import TriRawFit0321
import S6Stampk03210
import SepOrk03210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03210 : ∃ rs, Rectangle 3 2 1 false rs :=
  instance_done (d:=3) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk03210.forest)
    (l:=EdenSix.Rk03210.inkL) (r:=EdenSix.Rk03210.inkR)
    (by decide +kernel) Raw.fitted0321 ik03210L ik03210R EdenSix.Rk03210.complete

theorem done0321 : Account 3 2 1 :=
  separate Raw.fitted0321 (by unfold shared; omega) rectk03210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0321
