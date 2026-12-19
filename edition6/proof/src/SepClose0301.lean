import SepFinish
import TriRawFit0301
import S6Stampk03010
import SepOrk03010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03010 : ∃ rs, Rectangle 3 0 1 false rs :=
  instance_done (d:=3) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk03010.forest)
    (l:=EdenSix.Rk03010.inkL) (r:=EdenSix.Rk03010.inkR)
    (by decide +kernel) Raw.fitted0301 ik03010L ik03010R EdenSix.Rk03010.complete

theorem done0301 : Account 3 0 1 :=
  separate Raw.fitted0301 (by unfold shared; omega) rectk03010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0301
