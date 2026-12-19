import SepFinish
import TriRawFit0721
import S6Stampk07210
import SepOrk07210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07210 : ∃ rs, Rectangle 7 2 1 false rs :=
  instance_done (d:=7) (m:=2) (n:=1) (g:=false) (u:=EdenSix.Rk07210.forest)
    (l:=EdenSix.Rk07210.inkL) (r:=EdenSix.Rk07210.inkR)
    (by decide +kernel) Raw.fitted0721 ik07210L ik07210R EdenSix.Rk07210.complete

theorem done0721 : Account 7 2 1 :=
  separate Raw.fitted0721 (by unfold shared; omega) rectk07210

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0721
