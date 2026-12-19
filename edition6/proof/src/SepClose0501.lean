import SepFinish
import TriRawFit0501
import S6Stampk05010
import SepOrk05010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk05010 : ∃ rs, Rectangle 5 0 1 false rs :=
  instance_done (d:=5) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk05010.forest)
    (l:=EdenSix.Rk05010.inkL) (r:=EdenSix.Rk05010.inkR)
    (by decide +kernel) Raw.fitted0501 ik05010L ik05010R EdenSix.Rk05010.complete

theorem done0501 : Account 5 0 1 :=
  separate Raw.fitted0501 (by unfold shared; omega) rectk05010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0501
