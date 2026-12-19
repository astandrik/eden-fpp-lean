import SepFinish
import TriRawFit1600
import S6Stampk16000
import SepOrk16000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk16000 : ∃ rs, Rectangle 16 0 0 false rs :=
  instance_done (d:=16) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk16000.forest)
    (l:=EdenSix.Rk16000.inkL) (r:=EdenSix.Rk16000.inkR)
    (by decide +kernel) Raw.fitted1600 ik16000L ik16000R EdenSix.Rk16000.complete

theorem done1600 : Account 16 0 0 :=
  separate Raw.fitted1600 (by unfold shared; omega) rectk16000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1600
