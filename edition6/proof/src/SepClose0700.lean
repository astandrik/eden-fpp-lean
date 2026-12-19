import SepFinish
import TriRawFit0700
import S6Stampk07000
import SepOrk07000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07000 : ∃ rs, Rectangle 7 0 0 false rs :=
  instance_done (d:=7) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk07000.forest)
    (l:=EdenSix.Rk07000.inkL) (r:=EdenSix.Rk07000.inkR)
    (by decide +kernel) Raw.fitted0700 ik07000L ik07000R EdenSix.Rk07000.complete

theorem done0700 : Account 7 0 0 :=
  separate Raw.fitted0700 (by unfold shared; omega) rectk07000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0700
