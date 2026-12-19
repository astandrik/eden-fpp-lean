import SepFinish
import TriRawFit0320
import S6Stampk03200
import SepOrk03200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03200 : ∃ rs, Rectangle 3 2 0 false rs :=
  instance_done (d:=3) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk03200.forest)
    (l:=EdenSix.Rk03200.inkL) (r:=EdenSix.Rk03200.inkR)
    (by decide +kernel) Raw.fitted0320 ik03200L ik03200R EdenSix.Rk03200.complete

theorem done0320 : Account 3 2 0 :=
  separate Raw.fitted0320 (by unfold shared; omega) rectk03200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0320
