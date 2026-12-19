import SepFinish
import TriRawFit0302
import S6Stampk03020
import SepOrk03020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk03020 : ∃ rs, Rectangle 3 0 2 false rs :=
  instance_done (d:=3) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk03020.forest)
    (l:=EdenSix.Rk03020.inkL) (r:=EdenSix.Rk03020.inkR)
    (by decide +kernel) Raw.fitted0302 ik03020L ik03020R EdenSix.Rk03020.complete

theorem done0302 : Account 3 0 2 :=
  separate Raw.fitted0302 (by unfold shared; omega) rectk03020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0302
