import SepFinish
import TriRawFit0312
import S6Stampk03120
import SepOrk03120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03120 : ∃ rs, Rectangle 3 1 2 false rs :=
  instance_done (d:=3) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk03120.forest)
    (l:=EdenSix.Rk03120.inkL) (r:=EdenSix.Rk03120.inkR)
    (by decide +kernel) Raw.fitted0312 ik03120L ik03120R EdenSix.Rk03120.complete

theorem done0312 : Account 3 1 2 :=
  separate Raw.fitted0312 (by unfold shared; omega) rectk03120

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0312
