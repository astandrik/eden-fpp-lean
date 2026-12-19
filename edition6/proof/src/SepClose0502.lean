import SepFinish
import TriRawFit0502
import S6Stampk05020
import SepOrk05020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05020 : ∃ rs, Rectangle 5 0 2 false rs :=
  instance_done (d:=5) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk05020.forest)
    (l:=EdenSix.Rk05020.inkL) (r:=EdenSix.Rk05020.inkR)
    (by decide +kernel) Raw.fitted0502 ik05020L ik05020R EdenSix.Rk05020.complete

theorem done0502 : Account 5 0 2 :=
  separate Raw.fitted0502 (by unfold shared; omega) rectk05020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0502
