import SepFinish
import TriRawFit1202
import S6Stampk12020
import SepOrk12020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk12020 : ∃ rs, Rectangle 12 0 2 false rs :=
  instance_done (d:=12) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk12020.forest)
    (l:=EdenSix.Rk12020.inkL) (r:=EdenSix.Rk12020.inkR)
    (by decide +kernel) Raw.fitted1202 ik12020L ik12020R EdenSix.Rk12020.complete

theorem done1202 : Account 12 0 2 :=
  separate Raw.fitted1202 (by unfold shared; omega) rectk12020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1202
