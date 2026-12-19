import SepFinish
import TriRawFit0311
import S6Stampk03110
import SepOrk03110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03110 : ∃ rs, Rectangle 3 1 1 false rs :=
  instance_done (d:=3) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk03110.forest)
    (l:=EdenSix.Rk03110.inkL) (r:=EdenSix.Rk03110.inkR)
    (by decide +kernel) Raw.fitted0311 ik03110L ik03110R EdenSix.Rk03110.complete

theorem done0311 : Account 3 1 1 :=
  separate Raw.fitted0311 (by unfold shared; omega) rectk03110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0311
