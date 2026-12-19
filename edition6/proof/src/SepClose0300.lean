import SepFinish
import TriRawFit0300
import S6Stampk03000
import SepOrk03000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03000 : ∃ rs, Rectangle 3 0 0 false rs :=
  instance_done (d:=3) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk03000.forest)
    (l:=EdenSix.Rk03000.inkL) (r:=EdenSix.Rk03000.inkR)
    (by decide +kernel) Raw.fitted0300 ik03000L ik03000R EdenSix.Rk03000.complete

theorem done0300 : Account 3 0 0 :=
  separate Raw.fitted0300 (by unfold shared; omega) rectk03000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0300
