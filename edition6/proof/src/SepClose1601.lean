import SepFinish
import TriRawFit1601
import S6Stampk16010
import SepOrk16010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk16010 : ∃ rs, Rectangle 16 0 1 false rs :=
  instance_done (d:=16) (m:=0) (n:=1) (g:=false) (u:=EdenSix.Rk16010.forest)
    (l:=EdenSix.Rk16010.inkL) (r:=EdenSix.Rk16010.inkR)
    (by decide +kernel) Raw.fitted1601 ik16010L ik16010R EdenSix.Rk16010.complete

theorem done1601 : Account 16 0 1 :=
  separate Raw.fitted1601 (by unfold shared; omega) rectk16010

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1601
