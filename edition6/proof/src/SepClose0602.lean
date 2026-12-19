import SepFinish
import TriRawFit0602
import S6Stampk06020
import SepOrk06020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk06020 : ∃ rs, Rectangle 6 0 2 false rs :=
  instance_done (d:=6) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk06020.forest)
    (l:=EdenSix.Rk06020.inkL) (r:=EdenSix.Rk06020.inkR)
    (by decide +kernel) Raw.fitted0602 ik06020L ik06020R EdenSix.Rk06020.complete

theorem done0602 : Account 6 0 2 :=
  separate Raw.fitted0602 (by unfold shared; omega) rectk06020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0602
