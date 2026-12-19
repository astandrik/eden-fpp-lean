import SepFinish
import TriRawFit0522
import S6Stampk05220
import SepOrk05220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05220 : ∃ rs, Rectangle 5 2 2 false rs :=
  instance_done (d:=5) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk05220.forest)
    (l:=EdenSix.Rk05220.inkL) (r:=EdenSix.Rk05220.inkR)
    (by decide +kernel) Raw.fitted0522 ik05220L ik05220R EdenSix.Rk05220.complete

theorem done0522 : Account 5 2 2 :=
  separate Raw.fitted0522 (by unfold shared; omega) rectk05220

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0522
