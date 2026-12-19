import SepFinish
import TriRawFit0900
import S6Stampk09000
import SepOrk09000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09000 : ∃ rs, Rectangle 9 0 0 false rs :=
  instance_done (d:=9) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk09000.forest)
    (l:=EdenSix.Rk09000.inkL) (r:=EdenSix.Rk09000.inkR)
    (by decide +kernel) Raw.fitted0900 ik09000L ik09000R EdenSix.Rk09000.complete

theorem done0900 : Account 9 0 0 :=
  separate Raw.fitted0900 (by unfold shared; omega) rectk09000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0900
