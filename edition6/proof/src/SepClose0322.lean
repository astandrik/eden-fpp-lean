import SepFinish
import TriRawFit0322
import S6Stampk03220
import SepOrk03220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03220 : ∃ rs, Rectangle 3 2 2 false rs :=
  instance_done (d:=3) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk03220.forest)
    (l:=EdenSix.Rk03220.inkL) (r:=EdenSix.Rk03220.inkR)
    (by decide +kernel) Raw.fitted0322 ik03220L ik03220R EdenSix.Rk03220.complete

theorem done0322 : Account 3 2 2 :=
  separate Raw.fitted0322 (by unfold shared; omega) rectk03220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0322
